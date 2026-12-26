-- Small things every mod wants. Loaded before everything else, visible to all mods.

function vec(x, y, z) return Vector3(x or 0, y or 0, z or 0) end
function clamp(v, a, b) if v < a then return a elseif v > b then return b end return v end
function lerp(a, b, t) return a + (b - a) * clamp(t, 0, 1) end
function round(v, step) step = step or 1 return math.floor(v / step + 0.5) * step end
--- Slides v towards goal by at most step.
function approach(v, goal, step) if v < goal then return math.min(v + step, goal) end return math.max(v - step, goal) end

--- Deep copy of a plain table.
function copy(t)
  if type(t) ~= "table" then return t end
  local r = {}
  for k, v in pairs(t) do r[k] = copy(v) end
  return r
end

function contains(list, x) for i, v in ipairs(list) do if v == x then return i end end return nil end
function filter(list, f) local r = {} for _, v in ipairs(list) do if f(v) then r[#r + 1] = v end end return r end
function map(list, f) local r = {} for i, v in ipairs(list) do r[i] = f(v, i) end return r end
function keys(t) local r = {} for k in pairs(t) do r[#r + 1] = k end table.sort(r, function(a, b) return tostring(a) < tostring(b) end) return r end
function count(t) local n = 0 for _ in pairs(t) do n = n + 1 end return n end
function trim(s)
  local a, b = 1, #s
  while a <= b and s:byte(a) <= 32 do a = a + 1 end
  while b >= a and s:byte(b) <= 32 do b = b - 1 end
  return s:sub(a, b)
end
function split(s, sep)
  local r, from = {}, 1
  while true do
    local a, b = s:find(sep, from, true)
    r[#r + 1] = s:sub(from, a and a - 1 or nil)
    if not a then return r end
    from = b + 1
  end
end
--- The lines of a text as a list.
function lines(s) local r = split(s, "\n") for i, l in ipairs(r) do if l:sub(-1) == "\r" then r[i] = l:sub(1, -2) end end return r end

--- A list of the game (array, List) as a Lua table that starts at 1.
function totable(list) local r = {} if list == nil then return r end for _, v in each(list) do r[#r + 1] = v end return r end

--- class() or class(parent). Class(...) makes an object and calls object:init(...).
function class(parent)
  local c = {} c.__index = c
  return setmetatable(c, { __index = parent, __call = function(_, ...)
    local o = setmetatable({}, c)
    if o.init then o:init(...) end
    return o
  end })
end

--- Keys by the names of KeyCode: keydown("F5"), keyheld("LeftShift"). Always false while somebody types into a menu, except for the F keys, and behind a loading screen. What closed a menu counts again once it was let go.
local function key(f) return function(k) if ui.shut() then return false end if ui.typing() and not (type(k) == "string" and k:find("^F%d")) then return false end local on = f(type(k) == "string" and KeyCode[k] or k) return on and not (type(k) == "string" and not k:find("^F%d") and ui.taken(k)) end end
keydown, keyheld, keyup = key(function(k) return Input.GetKeyDown(k) end), key(function(k) return Input.GetKey(k) end), key(function(k) return Input.GetKeyUp(k) end)
--- "a/b/c.txt" -> "a/b", "c.txt"
function splitpath(p) for i = #p, 1, -1 do local c = p:sub(i, i) if c == "/" or c == "\\" then return p:sub(1, i - 1), p:sub(i + 1) end end return "", p end

--- All components of a kind in an object and its children.
function components(o, kind, hidden) return totable(o:GetComponentsInChildren(kind, hidden ~= false)) end

--- hook.replace(class, name, function(self, call) return result end)
function hook.replace(cls, name, a, b)
  local fn = b or a
  local function f(self, call)
    local r = fn(self, call)
    if r ~= nil then call.result = r end
    return false
  end
  if b then return hook.before(cls, name, a, f) end
  return hook.before(cls, name, f)
end

-- ---------------------------------------------------------------- settings

--[[ local cfg = config{ speed = 5, name = "" }
     A normal table that remembers itself: change a value and it's in BepInEx/config/<mod id>.json a
     moment later. Only changed values are written, so two games started from one folder don't
     overwrite each other. ]]
local configs = {}

function config(defaults, file)
  local m = core.current()
  local path = core.config .. "/" .. (file or (m and m.id or "core")) .. ".json"
  local function read()
    local text = core.read(path)
    if not text or trim(text) == "" then return {} end
    local ok, t = pcall(json.decode, text)
    if ok and type(t) == "table" then return t end
    print("Couldn't read " .. path .. ", using the defaults")
    return {}
  end
  local c, saved = copy(defaults), read()
  for k, v in pairs(saved) do if v ~= nil and (defaults[k] == nil or type(v) == type(defaults[k])) then c[k] = v end end
  local known = {}
  for k, v in pairs(c) do known[k] = json.encode(v, false) end
  local entry = {}
  function entry.save()
    local changed
    for k, v in pairs(c) do
      local s = json.encode(v, false)
      if s ~= known[k] then known[k] = s changed = changed or {} changed[k] = v end
    end
    if not changed then return end
    local now = read()
    for k, v in pairs(changed) do now[k] = v end
    core.write(path, json.encode(now))
  end
  configs[#configs + 1] = entry
  core.undo(function()
    entry.save()
    for i, e in ipairs(configs) do if e == entry then table.remove(configs, i) break end end
  end)
  return c
end

every(0.5, function() for _, c in ipairs(configs) do c.save() end end, true)
events.on("quit", function() for _, c in ipairs(configs) do c.save() end end)

--- Reads a BepInEx .cfg file: read_cfg("x.cfg").Section.Key, all as text. Nil if there is none.
function read_cfg(name)
  local text = core.read(core.config .. "/" .. name)
  if not text then return nil end
  local r, section = {}, nil
  for _, line in ipairs(lines(text)) do
    local s = line:sub(1, 1) == "[" and line:sub(2, (line:find("]", 1, true) or 2) - 1)
    if s then section = {} r[s] = section
    elseif section and line:sub(1, 1) ~= "#" then
      local at = line:find("=", 1, true)
      if at then section[trim(line:sub(1, at - 1))] = trim(line:sub(at + 1)) end
    end
  end
  return r
end
