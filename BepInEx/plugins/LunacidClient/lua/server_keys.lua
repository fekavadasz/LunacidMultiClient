--[[ Settings > Server settings: the sensitivity through a scope, voice chat, and the keys the server you're on has a use for. They come from its scripts, server.keybind{...} on the server
     or keybind{...} in a client script, and are gone when you leave. Which key you put them on is yours and is kept by that server.

     A server may say that its key counts more than yours (override): while you play there, that key does nothing else.

     serverkeys.sheet(list, mine, press, save)   what the server sent: its keys, and where you had put them
     serverkeys.add(name, t)                     one of a client script: { name, key, override, help, down, up }
     serverkeys.taken(path)                      does a server's key count more than ours here? ]]
local K = { version = 0 }
local all, order, mine, from_server = {}, {}, {}, {}
local save, over = nil, {}
local NAMES = { SPACE = "space", ENTER = "enter", RETURN = "enter", TAB = "tab", BACKSPACE = "backspace", CAPSLOCK = "capsLock", UP = "upArrow", DOWN = "downArrow", LEFT = "leftArrow", RIGHT = "rightArrow",
  SHIFT = "leftShift", LEFTSHIFT = "leftShift", RIGHTSHIFT = "rightShift", CTRL = "leftCtrl", LEFTCTRL = "leftCtrl", LEFTCONTROL = "leftCtrl", RIGHTCTRL = "rightCtrl", RIGHTCONTROL = "rightCtrl", ALT = "leftAlt", LEFTALT = "leftAlt", RIGHTALT = "rightAlt",
  INSERT = "insert", DELETE = "delete", HOME = "home", END = "end", PAGEUP = "pageUp", PAGEDOWN = "pageDown", COMMA = "comma", PERIOD = "period", MINUS = "minus", EQUALS = "equals", SLASH = "slash", BACKSLASH = "backslash", SEMICOLON = "semicolon", QUOTE = "quote", BACKQUOTE = "backquote", LEFTBRACKET = "leftBracket", RIGHTBRACKET = "rightBracket" }
local MICE = { MOUSE1 = "leftButton", MOUSE2 = "rightButton", MOUSE3 = "middleButton", MOUSE4 = "backButton", MOUSE5 = "forwardButton" }
--- Esc and the keys that open our own menus stay ours.
local function allowed(p) local l = p:lower() return not l:find("/escape$") and not l:find("/f[168]$") and not l:find("/f10$") end
--- "TAB", "G", "F3", "MOUSE4" or "<Keyboard>/tab" -> "<Keyboard>/tab". Anything else is no key at all: "".
function K.path(s)
  s = trim(tostring(s or ""))
  if #s > 60 then return "" end
  local up = s:upper()
  local p = s:find("^<%a+>/[%w/]+$") and s or MICE[up] and "<Mouse>/" .. MICE[up] or NAMES[up] and "<Keyboard>/" .. NAMES[up] or up:find("^[%a%d]$") and "<Keyboard>/" .. up:lower() or up:find("^F%d%d?$") and "<Keyboard>/" .. up:lower() or ""
  return allowed(p) and p or ""
end

local function count_over()
  over = {}
  for _, id in ipairs(order) do local e = all[id] if e.override and e.path ~= "" then over[e.path:lower()] = e.name end end
  K.version = K.version + 1
  if binds and binds.refresh then binds.refresh() end
end
function K.taken(path) return path ~= nil and path ~= "" and over[path:lower()] or nil end
function K.any() return #order > 0 end

local function release(e) if e.on then e.on = false if e.up then pcall(e.up) end end end
function K.add(id, t)
  local first = K.path(t.key)
  local e = { id = id, name = ui.plain(tostring(t.name or id)):sub(1, 40), help = t.help and ui.plain(tostring(t.help)):sub(1, 160) or nil, first = first, path = mine[id] or first, override = t.override == true, down = t.down, up = t.up }
  if all[id] then release(all[id]) else if #order >= 64 then return false end order[#order + 1] = id end
  all[id] = e
  count_over()
  return true
end
function K.remove(id) local e = all[id] if not e then return end release(e) all[id] = nil table.remove(order, contains(order, id)) from_server[id] = nil count_over() end
function K.forget() for _, id in ipairs(copy(order)) do K.remove(id) end mine, save = {}, nil end
--- press(id, down): the server wants to hear about it. keep(id, path or nil): remember this for me.
function K.sheet(list, saved, press, keep)
  save, mine = keep, {}
  if type(saved) == "table" then for id, p in pairs(saved) do if type(p) == "string" then mine[tostring(id)] = p == "" and "" or K.path(p) end end end
  local now = {}
  for _, t in ipairs(type(list) == "table" and list or {}) do
    if type(t) == "table" and type(t.id) == "string" and #t.id < 130 then
      now[t.id] = true from_server[t.id] = true
      K.add(t.id, { name = t.name, key = t.key, override = t.override, help = t.help, down = function() press(t.id, true) end, up = function() press(t.id, false) end })
    end
  end
  for id in pairs(copy(from_server)) do if not now[id] then K.remove(id) end end
  for _, id in ipairs(order) do all[id].path = mine[id] or all[id].first end
  count_over()
end
--- You put it somewhere else. nil: where the server had it.
function K.assign(id, path)
  local e = all[id]
  if not e or path and path ~= "" and not allowed(path) then return end
  if path == e.first then path = nil end
  release(e)
  mine[id], e.path = path, path or e.first
  count_over()
  if save then save(id, path) end
end

local found = {}
local function key_of(path)
  if path == "" then return nil end
  local f = found[path]
  if f == nil then f = InputSystem.FindControl(path) or false found[path] = f end
  return f or nil
end
events.on("update", function()
  if #order == 0 then return end
  local c = con()
  local free = me() ~= nil and c ~= nil and c.Current_Gameplay_State == 0 and not ui.typing() and not (ui.pointer() and not ui.open()) and not (binds and binds.listening())
  for _, id in ipairs(order) do
    local e = all[id]
    if e then
      local k = key_of(e.path)
      local on = free and k ~= nil and k.isPressed == true
      if on ~= (e.on == true) then e.on = on local f = on and e.down or not on and e.up if f then f() end end
    end
  end
end)

local MODES, HOW = { "push", "toggle", "open" }, { "Hold the key", "Press on, press off", "Always open" }
local function voice_part(g)
  local t = mods.get("lunacid.together")
  local v = t and t.voice
  if not v then return end
  g:title("Voice chat")
  if not v.allowed() then g:text("This server has voice chat switched off.", { color = "dim" }) return end
  local k = v.keep
  k.on = g:toggle("Microphone", k.on, { note = "Off: nobody hears you and the microphone stays off. You still hear the others" })
  if k.on then
    local level, live, there, wrong = v.meter()
    local names, all = { "The one Windows uses" }, v.devices()
    for _, n in ipairs(all) do names[#names + 1] = #n > 34 and n:sub(1, 33) .. "..." or n end
    if #all == 0 then g:text(wrong and "The microphone can't be used: " .. wrong or "No microphone found.", { color = "bad" })
    else
      local at = contains(all, k.device)
      local now = g:choice("Which one", names, at and at + 1 or 1)
      k.device = now > 1 and all[now - 1] or ""
    end
    k.mode = MODES[g:choice("Talking", HOW, contains(MODES, k.mode) or 1)]
    if k.mode ~= "open" then
      g:row({ 1, 190 }, function(g) g:space(4) g:text(k.mode == "push" and "Hold to talk" or "Talking on and off", { size = 15, gap = 1 }) end, function(g) binds.button(g, { key = "Voice", path = binds.path("Voice") }) end)
      g:space(4)
    end
    k.gain = g:slider("Your loudness", k.gain, 0.2, 4, 0.05, "%", 1)
    if k.mode == "open" then k.gate = g:slider("Starts at", k.gate, 0.002, 0.2, 0.002, function(x) return round(x * 500) .. "%" end, 0.02) end
    local x, y, w = g:place(16)
    g:bar(x, y + 2, w, 12, clamp(level * 5, 0, 1), { color = live and "#7FE08A" or "#6A5A7A" })
    if k.mode == "open" then g:rect(x + w * clamp(k.gate * 5, 0, 1), y - 1, 2, 18, { color = "accent" }) end
    if there then v.test = g:toggle("Hear yourself", v.test, { note = "To try it out. Nobody else hears you meanwhile" }) end
  end
  k.volume = g:slider("Loudness of the others", k.volume, 0, 2, 0.05, "%", 1)
  g:note("Mute somebody: Players, in this menu.")
end

function K.page(g)
  g:scroll(g.page_height and g:page_height() or 560, function(g)
    g:title("Aiming")
    aiming.scoped = g:slider("Scoped in sensitivity", aiming.scoped, 0.1, 5, 0.01, function(x) return string.format("%.2fx", x) end, 1)
    g:note("Times your normal sensitivity, while you look through a scope or down the sights. 1: the same as without. Yours, on every server.")
    voice_part(g) g:title("Keybinds") K.keys(g)
  end, "server")
end
function K.keys(g)
  if #order == 0 then g:text("This server has no keys of its own.", { color = "dim" }) return end
  g:note("Keys this server has a use for. Left click changes one, right click takes it off. Where you put them is kept by the server.")
  local any = false
  do
    for _, id in ipairs(order) do
      local e = all[id]
      local also = e.path ~= "" and binds.uses(e.path) or {}
      g:row({ 1, 190 }, function(g)
        g:space(4)
        g:text(e.name, { size = 15, gap = 1 })
        if #also > 0 then g:text((e.override and "Instead of: " or "Also: ") .. table.concat(also, ", "), { size = 13, color = e.override and "accent" or "bad", gap = 1 }) end
        if e.help then g:text(e.help, { size = 13, color = "dim", gap = 4 }) end
      end, function(g) binds.button(g, { key = "server:" .. id, path = e.path }, e.override) end)
      any = any or e.override
      g:space(4)
    end
  end
  if any then g:row({ 26, 1 }, function(g) local x, y = g:place(16) g:gem(x + 10, y + 9, 16) end, function(g) g:note("The server's key counts more than yours while you're here.") end) end
  if g:button("Back to the server's keys") then for _, id in ipairs(order) do if mine[id] then K.assign(id, nil) end end end
end
return K
