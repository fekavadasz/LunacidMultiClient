--[[ The game's events, passed on to the server. Only those a script there listens to: its list is on the notice board
     under "events". An entry "call:Class.Function" is any function of the game. ]]
local bridge = {}
local on = {}

--- What's left of a value on its way out: numbers, texts, places, and for things of the game their name and place.
local function flat(x)
  local t = type(x)
  if t == "number" or t == "string" or t == "boolean" or t == "nil" then return x end
  if t ~= "userdata" then return nil end
  local k = typeof(x)
  if k == "Vector2" then return { x = x.x, y = x.y } elseif k == "Vector3" then return { x = round(x.x, 0.01), y = round(x.y, 0.01), z = round(x.z, 0.01) } end
  if not is(x, Component) and not is(x, GameObject) then return nil end
  if not alive(x) then return nil end
  local r = { name = trim((x.name:gsub("%(Clone%)", ""))) }
  local p = x.transform.position
  r.at = { x = round(p.x, 0.01), y = round(p.y, 0.01), z = round(p.z, 0.01) }
  if k == "AI_simple" then r.health, r.max_health = round(x.health), round(x.health_max) end
  return r
end

local function send(name, args) session:Send("event", packet():str(name):str(json.encode(args, false)), 0) end

local function listen(name)
  if name:sub(1, 5) ~= "call:" then
    return events.on(name, function(...)
      if join.stage ~= "playing" then return end
      local t, out = table.pack(...), {}
      for i = 1, t.n do out[i] = flat(t[i]) end
      send(name, out)
    end, 900)
  end
  local class, method = name:match("^call:([%w_]+)%.([%w_]+)$")
  if not class then return nil end

  -- the game's own classes only, nothing of Unity or Windows

  if not core.of_game(class) then print("The server wanted to listen to " .. class .. ", which isn't part of the game") return nil end
  return hook.before(class, method, function(self, call)
    if join.stage ~= "playing" then return end
    local args = {}
    for i = 1, 8 do local ok, v = pcall(function() return call[i] end) if not ok then break end args[i] = flat(v) end
    local me_ = self and flat(self) or {}
    send(name, { { object = me_.name, at = me_.at, args = args } })
  end, 900)
end

function bridge.sheet(list)
  local want = {}
  for i, n in ipairs(type(list) == "table" and list or {}) do if i <= 200 and type(n) == "string" and n ~= "update" and n ~= "gui" and n ~= "lateUpdate" and n ~= "fixedUpdate" then want[n] = true end end
  for _, n in ipairs(keys(on)) do if not want[n] then if on[n] then on[n].remove() end on[n] = nil end end
  for n in pairs(want) do
    if on[n] == nil then
      local ok, h = pcall(listen, n)
      if not ok then print("The server listens to " .. n .. ": " .. tostring(h)) end
      on[n] = ok and h or false
    end
  end
end
events.on("together.session", function() if not session.Online then bridge.sheet({}) end end)
return bridge
