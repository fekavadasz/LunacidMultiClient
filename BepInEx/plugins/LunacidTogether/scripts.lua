--[[ Client scripts: the part of a server's scripts that runs on this PC, inside the fence of fence.lua.
     The server pins a list of them to its notice board. The files are kept in BepInEx/server-resources/<address>/<script>,
     where you can look at them. They're checked against the server's list (SHA-256) every time, and only what's missing
     or different comes over again. ]]
local fence = require "fence"
local scripts = {}
local PART = core.piece             -- bytes in one piece of a file
local LEAST, MOST = 2, 48           -- how many pieces may be on their way at once
local MAX_FILES = 400
local KINDS = { lua = 1, json = 1, txt = 1, png = 1, jpg = 1, wav = 1, ogg = 1, mp3 = 1, glb = 1 }
local clients = {}                 -- id -> client part
local function extension(p) return (p:match("%.(%w+)$") or ""):lower() end
local function safe_path(p) return type(p) == "string" and #p < 120 and p:find("^[%w_%-%. /]+$") and not p:find("..", 1, true) and p:sub(1, 1) ~= "/" and KINDS[extension(p)] ~= nil end
scripts.bytes, scripts.got = 0, 0  -- what this server sends, and how much of it is here

local wanted, queue = {}, {}       -- files on their way: hash -> { have, got, total, done, asked = pieces asked for, at = when }. queue: those with pieces nobody asked for yet
local flight, quickest, slower = 0, nil, 0
scripts.window = 8                 -- how many pieces are on their way at once. It finds its own size, see scripts.data

local function valid(s)
  if type(s) ~= "table" or type(s.id) ~= "string" or not s.id:find("^[%w_%-%. ]+$") or #s.id > 60 then return false end
  local n = 0
  for _, l in ipairs{ s.client, s.files } do
    if type(l) ~= "table" then return false end
    for _, f in ipairs(l) do
      if type(f) ~= "table" or not safe_path(f.path) or type(f.hash) ~= "string" or #f.hash ~= 64 or type(f.size) ~= "number" or f.size < 0 or f.size >= 2 ^ 40 then return false end
      n = n + 1
    end
  end
  return n <= MAX_FILES
end

local function close_client(id)
  local c = clients[id]
  if not c then return end
  clients[id] = nil
  c.gone = true
  sounds.stop{ script = id }
  if c.box then c.box.stop() end
end

local function open_client(c, files)
  local s = c.sheet
  local function tell(event, args)
    local text = json.encode({ s.id, event, args }, false)
    session:Send("to_server", packet():str(text), 0)
  end
  c.box = fence.new(s.id, files, tell)
  for _, f in ipairs(s.client) do
    if extension(f.path) == "lua" and not c.box.run(core.read(files[f.path]) or "", f.path) then toast("A script of this server broke, see F1", "bad") c.box.stop() c.box = nil return end
  end
  c.open, c.files = true, files
  scripts.say_ready(c)
end

--- The server's part hears about it once we're allowed to talk, which is after "ready".
function scripts.say_ready(c) if c.open and not c.told and (join.stage == "loading" or join.stage == "playing") then c.told = true session:Send("event", packet():str("part"):str(json.encode({ c.sheet.id }, false)), 0) end end
events.on("together.playing", function() for _, c in pairs(clients) do scripts.say_ready(c) end end)

--- One folder for every server, named after its address.
local function folder() return (tostring(session.Address):gsub("[^%w%.%-]", "_"):sub(1, 60)) .. "_" .. math.floor(session.Port or 0) end

local function fetch(c)
  local files, open_files, bytes = {}, 0, 0
  local function check() if open_files == 0 and not c.gone then c.loading = nil open_client(c, files) end end
  c.loading = true
  open_files = 1
  for _, l in ipairs{ c.sheet.client, c.sheet.files } do
    for _, f in ipairs(l) do
      local e = extension(f.path)
      local place = folder() .. "/" .. c.sheet.id .. "/" .. f.path
      local here = core.here(place, f.hash)
      if here then files[f.path] = here
      else
        open_files, bytes = open_files + 1, bytes + f.size
        local w = wanted[f.hash]
        if not w then w = { hash = f.hash, ext = e, have = {}, got = 0, total = math.max(1, math.ceil(f.size / PART)), done = {}, asked = 0, at = {} } wanted[f.hash] = w queue[#queue + 1] = w end
        w.done[#w.done + 1] = function()
          local ok, path = pcall(core.store, place, f.hash)
          path = ok and path or nil
          if not path then if not c.gone then toast("A file of this server arrived broken", "bad") close_client(c.sheet.id) end return end
          assets.forget(path)
          files[f.path] = path open_files = open_files - 1 check()
        end
      end
    end
  end
  scripts.bytes = scripts.bytes + bytes
  open_files = open_files - 1
  check()
end

-- As many pieces as the window allows, across files: a hundred small ones don't wait for each other.
local function ask()
  while queue[1] and flight < math.floor(scripts.window) do
    local w = queue[1]
    session:Send("res_get", packet():str(w.hash):u32(w.asked), 0)
    w.at[w.asked + 1] = Time.realtimeSinceStartup
    w.asked, flight = w.asked + 1, flight + 1
    if w.asked >= w.total then table.remove(queue, 1) end
  end
end
events.on("update", function() if queue[1] and session.Online then ask() end end)

--- A piece took this long. While they come back quickly there's room for more. When they start to queue up somewhere, a slow line is
--- full: fewer then, or the game itself would lag for as long as the download runs.
local function measure(took, now)
  quickest = math.min(quickest or took, took)
  if took < quickest * 1.5 + 0.06 then scripts.window = math.min(MOST, scripts.window + (slower == 0 and 1 or 1 / scripts.window))      -- fast at first, carefully once it was too much
  elseif now > slower then scripts.window, slower = math.max(LEAST, scripts.window * 0.7), now + took end
end

function scripts.data(sender, r)
  if sender ~= 0 then return end
  local hash, i = r:str(64), r:u32()
  local w = wanted[hash]
  if not w or i >= w.total or w.have[i + 1] or not w.at[i + 1] then return end
  local now = Time.realtimeSinceStartup
  flight = flight - 1
  measure(now - w.at[i + 1], now)
  local ok, size = pcall(core.store_part, hash, i * PART, r)
  if not ok then print("Can't keep a file of this server: " .. tostring(size)) size = 0 end                -- a full disk. It ends as "arrived broken"
  w.have[i + 1] = true
  w.got = w.got + 1
  scripts.got = math.min(scripts.bytes, scripts.got + size)
  if w.got < w.total then return end
  wanted[hash] = nil
  for _, f in ipairs(w.done) do f() end
  pcall(core.store_drop, hash)
end

--- The host's list of resources changed.
function scripts.sheet(t)
  local now = {}
  for i, s in ipairs(type(t.list) == "table" and t.list or {}) do
    if i <= 60 and valid(s) then now[s.id] = s else print("The server sent something odd instead of a script") end
  end
  for _, id in ipairs(keys(clients)) do if not now[id] or json.encode(now[id], false) ~= clients[id].text then close_client(id) end end
  for _, id in ipairs(keys(now)) do local s = now[id] if not clients[id] then local c = { sheet = s, text = json.encode(s, false) } clients[id] = c fetch(c) end end
end

function scripts.from_server(text)
  local ok, t = pcall(json.decode, text)
  local c = ok and type(t) == "table" and clients[t[1]]
  if c and c.box and type(t[2]) == "string" then c.box.fire(t[2], numbered(type(t[3]) == "table" and t[3] or {})) end
end

--- Where a file of one of the server's scripts is on this PC, once it's here.
function scripts.file(id, path) local c = clients[id] return c and c.files and c.files[path] or nil end

--- How many client parts run here, and how many are still loading.
function scripts.count() local n, l = 0, 0 for _, c in pairs(clients) do n = n + 1 if c.loading then l = l + 1 end end return n, l end

events.on("together.session", function()
  for _, id in ipairs(keys(clients)) do close_client(id) end
  for hash in pairs(wanted) do pcall(core.store_drop, hash) end                                  -- halves of files nobody waits for any more
  wanted, queue, scripts.bytes, scripts.got = {}, {}, 0, 0
  flight, quickest, slower, scripts.window = 0, nil, 0, 8
  -- the host's list can be here before the word that we're connected
  if session.Online and session.Shared:ContainsKey("resources") then
    local ok, t = pcall(json.decode, session.Shared["resources"])
    if ok then scripts.sheet(t) end
  end
end, -100)
core.undo(function() for _, id in ipairs(keys(clients)) do close_client(id) end end)

return scripts
