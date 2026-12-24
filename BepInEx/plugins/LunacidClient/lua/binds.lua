-- Your own keys, on top of whatever the game and its BINDINGS.txt say. Never sent to anybody.
local binds = {}
local start = {}                                 -- "Jump:0" -> "<Keyboard>/space", "" = removed
for _, x in ipairs(split(old.Binds and old.Binds.Overrides or "", ";")) do local at = x:find("=", 1, true) if at and at > 1 then start[x:sub(1, at - 1)] = x:sub(at + 1) end end

-- How it is until somebody changes it. The game's own ones: F uses a quick item, Q goes on to the next, and 1, 2, 3 belong to the
-- weapons now, so what the game had there is taken off. The rest of the game's keys stays as it is.
local LAYOUT = 2
local GAME = { ["UseITEM:0"] = "<Keyboard>/f", ["NextITEM:0"] = "<Keyboard>/q", ["LastITEM:0"] = "", ["Swap:0"] = "" }
local MINE = { crouch = "<Keyboard>/leftCtrl", inspect = "<Keyboard>/z", reload = "<Keyboard>/r", camera = "<Keyboard>/x", voice = "<Keyboard>/b", chat = "<Keyboard>/t", weapon1 = "<Keyboard>/1", weapon2 = "<Keyboard>/2", weapon3 = "<Keyboard>/3" }
for _, n in ipairs(keys(MINE)) do MINE[n .. "_2"] = "" end                       -- everything has room for a second key
local first = copy(MINE) first.keys = start
local store = config(first, "lunacid.combat.keys")
local function standard() local k = copy(store.keys) for n, p in pairs(GAME) do k[n] = p end store.keys = k for n, p in pairs(MINE) do store[n] = p end end
if store.layout ~= LAYOUT then standard() store.layout = LAYOUT end
local OURS = { Crouch = "crouch", Inspect = "inspect", Reload = "reload", Camera = "camera", Voice = "voice", Chat = "chat", ["Weapon 1"] = "weapon1", ["Weapon 2"] = "weapon2", ["Weapon 3"] = "weapon3" }            -- keys the game knows nothing about, and where they're written down
for _, n in ipairs(keys(OURS)) do OURS[n .. "/2"] = OURS[n] .. "_2" end
local before = {}                                -- what the game had there, to go back to

local ORDER = { "Move forward", "Move back", "Move left", "Move right", "Attack", "Block", "Jump", "Sprint on/off", "Crouch", "Open/close menus", "Weapon 1", "Weapon 2", "Weapon 3", "Next weapon", "Left ring", "Right ring", "Reload", "Inspect weapon", "Camera view", "Interact",
  "Use quick item", "Previous quick item", "Next quick item", "180 turn, hold", "180 turn, press", "Voice chat", "Chat" }
local NAMES = { ["Move:up"] = ORDER[1], ["Move:down"] = ORDER[2], ["Move:left"] = ORDER[3], ["Move:right"] = ORDER[4], Fire = "Attack", Block = "Block", Jump = "Jump", Sprint = "Sprint on/off", INV = "Open/close menus",
  Magic1 = "Left ring", Magic2 = "Right ring", Swap = "Next weapon", Activate = "Interact", UseITEM = "Use quick item", LastITEM = "Previous quick item", NextITEM = "Next quick item",
  ["Spin:modifier"] = "180 turn, hold", ["Spin:button"] = "180 turn, press" }

local ext = import("UnityEngine.InputSystem.InputActionRebindingExtensions")
local function override(a, i, path) ext.ApplyBindingOverride(a, i, path) end

--- The game has one set of keys for playing and one for its menus.
local function maps_of(pi)
  local r = {}
  if pi.actions then for _, n in ipairs{ "Player", "UI" } do local m = pi.actions:FindActionMap(n, false) if m then r[#r + 1] = m end end end
  return r
end
local function find(m, key)
  local name, i = key:match("^(.*):(%d+)$")
  if not name or (m.name == "UI" and name ~= "INV") then return nil end           -- the key that opens the menus also closes them
  i = tonumber(i)
  local a = m:FindAction(name, false)
  if a and i < a.bindings.Count and not a.bindings[i].isComposite then return a, i end
end
local function id(pi, m, key) return pi:GetInstanceID() .. "/" .. m.name .. "/" .. key end

local muted = {}                                 -- what a server's own keys took off the game's: id -> { action, place, path }
local function apply()
  core.second_keys()
  local taken = serverkeys and serverkeys.taken or function() end
  if next(store.keys) then
    for _, pi in each(PlayerInput.all) do
      for _, m in ipairs(maps_of(pi)) do
        for key, path in pairs(store.keys) do
          local a, i = find(m, key)
          if a then
            local now, k = a.bindings[i].effectivePath or "", id(pi, m, key)
            local want = m.name == "Player" and taken(path) and "" or path
            if now ~= want then
              if before[k] == nil then before[k] = muted[k] and muted[k][3] or now end
              override(a, i, want)
            end
            muted[k] = nil
          end
        end
      end
    end
  end
  -- a server's key that counts more: nothing else happens on it while you play. In the inventory it's the game's again.
  for k, x in pairs(muted) do if not taken(x[3]) then muted[k] = nil pcall(override, x[1], x[2], x[3]) end end
  if serverkeys and serverkeys.any() then
    for _, pi in each(PlayerInput.all) do
      local m = pi.actions and pi.actions:FindActionMap("Player", false)
      if m then for _, a in each(m.actions) do for i, b in each(a.bindings) do
        local key = a.name .. ":" .. i
        local p = b.effectivePath or ""
        if not b.isComposite and store.keys[key] == nil and taken(p) then muted[id(pi, m, key)] = { a, i, p } override(a, i, "") end
      end end end
    end
  end
  -- the game also blocks on Ctrl: take that key off "Block" so it can crouch
  if (store.crouch .. store.crouch_2):lower():find("ctrl") then
    for _, pi in each(PlayerInput.all) do
      local a = pi.actions and pi.actions:FindAction("Block", false)
      if a then for i, b in each(a.bindings) do if not store.keys["Block:" .. i] and (b.effectivePath or ""):lower():find("ctrl") then override(a, i, "") end end end
    end
  end
end
-- Until 2.28 the chat's key was a letter in the settings of Lunacid Together. Whoever had another one keeps it.
if not store.chat_moved then
  local ok, t = pcall(function() return json.decode(core.read(core.config .. "/lunacid.together.json")) end)
  local k = ok and type(t) == "table" and t.chat_key
  if type(k) == "string" then store.chat = serverkeys.path(k) end
  store.chat_moved = true
end
every(0.5, apply, true)                          -- the game loads its own bindings again every time you alt-tab back

function binds.refresh() apply() end
local function set(key, path) if key:sub(1, 7) == "server:" then serverkeys.assign(key:sub(8), path) return end if OURS[key] then store[OURS[key]] = path else local k = copy(store.keys) k[key] = path store.keys = k end apply() end

local function reset_all()
  for _, pi in each(PlayerInput.all) do
    for _, m in ipairs(maps_of(pi)) do
      for key in pairs(store.keys) do local a, i = find(m, key) local was = a and before[id(pi, m, key)] if was then override(a, i, was) end end
    end
  end
  store.keys, before = {}, {}
  standard() apply()
end

local found = {}
-- Is one of our own keys down? "Crouch", "Inspect", "Reload", "Camera", "Weapon 1", "Weapon 2" or "Weapon 3"
local function pressed(which)
  local path, f = store[OURS[which]], found[which]
  if serverkeys and serverkeys.taken(path) then return false end
  if not f or f.path ~= path then f = { path = path, key = path ~= "" and InputSystem.FindControl(path) or nil } found[which] = f end
  return f.key ~= nil and f.key.isPressed
end
function binds.held(which) return pressed(which) or pressed(which .. "/2") end
function binds.crouch_held() return binds.held("Crouch") end

-- ---------------------------------------------------------------- listening for a key

local listening, quiet, held = nil, 0, {}
local rows, rows_at = nil, -1
local KEYBOARD, MOUSE, PAD = import("UnityEngine.InputSystem.Keyboard"), import("UnityEngine.InputSystem.Mouse"), import("UnityEngine.InputSystem.Gamepad")
local BUTTON = import("UnityEngine.InputSystem.Controls.ButtonControl")
local IGNORE = { "anyKey", "press", "ctrl", "shift", "alt" }

--- Everything held down right now, as { path = true }. The game reads its input on physics ticks, so "just pressed" would miss some.
local function down(pad)
  local r = {}
  for name, d in pairs(pad and { Gamepad = PAD.current } or { Keyboard = KEYBOARD.current, Mouse = MOUSE.current }) do
    for _, c in each(d.allControls) do
      if is(c, BUTTON) and not contains(IGNORE, c.name) and c.isPressed then r["<" .. name .. ">" .. c.path:gsub("^/[^/]+", "")] = true end
    end
  end
  return r
end

function binds.path(which) return store[OURS[which]] or "" end
function binds.listening() return listening ~= nil end
function binds.stop() listening = nil quiet = Time.unscaledTime + 0.25 end
events.on("update", function()
  if not listening then return end
  local now = down(listening.pad)
  if Time.unscaledTime < quiet then held = now return end
  for p in pairs(now) do
    if not held[p] then
      local l = p:lower()
      if not l:find("/escape$") and not l:find("/f[168]$") and not l:find("/f10$") then set(listening.key, p) end
      binds.stop()
      return
    end
  end
  held = now
end)

-- ---------------------------------------------------------------- the menu page

local function pretty(path)
  if path == "" then return "none" end
  local s = path:match("/(.*)$") or path
  s = s:gsub("Button$", ""):gsub("(%l)(%u)", "%1 %2"):gsub("/", " ")
  return (path:sub(1, 7) == "<Mouse>" and "Mouse " or "") .. s:sub(1, 1):upper() .. s:sub(2)
end

rows, rows_at = nil, -1
local function read_rows()
  if rows and Time.unscaledTime - rows_at < 0.3 then return rows end
  rows_at, rows = Time.unscaledTime, {}
  for _, n in ipairs(ORDER) do rows[n] = {} end
  local function ours(label, key) rows[label] = { { key = key, path = store[OURS[key]] }, { key = key .. "/2", path = store[OURS[key .. "/2"]] } } end
  ours("Crouch", "Crouch") ours("Inspect weapon", "Inspect") ours("Camera view", "Camera") ours("Reload", "Reload") ours("Voice chat", "Voice") ours("Chat", "Chat")
  for i = 1, 3 do ours("Weapon " .. i, "Weapon " .. i) end
  for _, pi in each(PlayerInput.all) do
    local m = pi.actions and pi.actions:FindActionMap("Player", false)
    if m then
      for _, a in each(m.actions) do
        for i, b in each(a.bindings) do
          local label = not b.isComposite and NAMES[a.name .. (b.isPartOfComposite and ":" .. b.name:lower() or "")]
          if label then
            local was = muted[id(pi, m, a.name .. ":" .. i)]
            local now = was and was[3] or store.keys[a.name .. ":" .. i] or b.effectivePath or ""
            local second = (b.path or "") == ""                                                              -- the place we made for it
            local origin = (b.path or "") ~= "" and b.path or b.effectivePath or ""                          -- a removed key has no path left, so judge its slot by what the game had there
            local pad = not second and origin:find("^<Gamepad>") ~= nil
            if second or pad or origin:find("^<Keyboard>") or origin:find("^<Mouse>") then table.insert(rows[label], { key = a.name .. ":" .. i, path = now, pad = pad }) end
          end
        end
      end
      break
    end
  end
  return rows
end

--- What of ours is on this key, by name.
function binds.uses(path)
  local r, l = {}, path:lower()
  local all = read_rows()
  for _, n in ipairs(ORDER) do for _, s in ipairs(all[n]) do if s.path:lower() == l and not contains(r, n) then r[#r + 1] = n end end end
  return r
end
--- One key to click on. mark: the little gem of a server's key that counts more.
function binds.button(g, s, mark, double)
  local mine = listening and listening.key == s.key
  local hit, which = g:button(mine and "press..." or pretty(s.path), { height = 30, on = mine, style = double and "danger" or "" })
  if mark then local x, y, w = g:place(0) g:gem(x + w - 12, y - 23, 16) g:space(-10) end
  if hit and not listening and Time.unscaledTime > quiet then
    if which == 1 then set(s.key, "") rows = nil else listening = s quiet = Time.unscaledTime + 0.15 end
  end
end

function binds.page(g)
  g:note("Left click changes a key, right click removes it, Esc cancels.")
  local all, used, twice, theirs = read_rows(), {}, false, false
  for n, r in pairs(all) do if n:sub(1, 3) ~= "180" then local seen = {} for _, s in ipairs(r) do local p = s.path:lower() if p ~= "" and not seen[p] then seen[p] = true used[p] = (used[p] or 0) + 1 end end end end
  local function key(g, s)
    if not s then g:space(38) return end
    local double, taken = (used[s.path:lower()] or 0) > 1, serverkeys and serverkeys.taken(s.path)
    twice, theirs = twice or double, theirs or taken ~= nil
    binds.button(g, s, taken ~= nil, double)
  end
  g:row({ 150, 2, 1 }, function() end, function(g) g:row({ 1, 1 }, function(g) g:text("First key", { size = 13, color = "dim", gap = 2 }) end, function(g) g:text("Second key", { size = 13, color = "dim", gap = 2 }) end) end, function(g) g:text("Gamepad", { size = 13, color = "dim", gap = 2 }) end)
  g:scroll(g.page_height and math.max(200, g:page_height() - 115) or 430, function(g)
    for _, n in ipairs(ORDER) do
      local k, p = {}, nil
      for _, s in ipairs(all[n]) do if s.pad then p = p or s elseif #k < 2 then k[#k + 1] = s end end
      g:row({ 145, 1, 1, 1 }, function(g) g:space(4) g:text(n, { size = 14 }) end, function(g) key(g, k[1]) end, function(g) key(g, k[2]) end, function(g) key(g, p) end)
    end
  end, "keys")
  if theirs then g:row({ 26, 1 }, function(g) local x, y = g:place(16) g:gem(x + 10, y + 9, 16) end, function(g) g:note("This server uses that key itself. Yours is back as soon as you leave.") end) end
  if twice then g:text("Red keys do more than one thing.", { size = 14, color = "bad" }) end
  if g:button("Back to the standard keys") then binds.stop() reset_all() rows = nil end
end

return binds
