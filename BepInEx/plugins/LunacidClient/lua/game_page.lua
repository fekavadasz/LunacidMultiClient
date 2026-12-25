--[[ The game's own settings for the client's menu, under Settings > General, Gameplay, Video and Audio. Everything is written
     where the game keeps it, so nothing is lost without this mod. ]]
local page = {}
local window_mode = require "window_mode"
local FILTERS = { "Midnight", "VHS", "PSX", "Vaporwave", "Silent", "Clean" }
local QUALITY = { "Lowest", "Low", "Normal" }
local COMPASS = { "None", "Simple", "King" }
local STEPS = { "Class", "Default", "Knight", "Witch", "Vampire", "Undead", "Royal", "Cleric", "Shinobi", "Forsaken", "Squeak" }
local SPEED = { "Off", "60", "40", "20" }
local NORMAL = { SETT_GAMMA = 1, FOV = 65, SETT_VOL = 1, SENS = 10, SETT_BOB = 1 }  -- what the game starts with, Save.ResetSYS

--- The title screen has a CONTROL as well, with the same settings in it, only nobody to play. game.control() leaves that one out.
local title
local function sys()
  local c = con()
  if c then return c end
  if not title or not alive(title) then title = Object.FindObjectOfType(CONTROL) end
  return title
end

local due
local function keep() due = Time.unscaledTime + 0.6 end                            -- dragging a slider writes the file once, not a hundred times
local function write() due = nil local c = sys() if c and c.CURRENT_SYS_DATA then Save.SAVE_SYSTEM(c) end end
events.on("update", function() if due and Time.unscaledTime > due then write() end end)
events.on("quit", function() if due then write() end end)

--- The camera with the effects: the player's, or the one of the title screen.
local function lens()
  local p = me()
  if p and p.CAM2 then return p.CAM2 end
  local g = GameObject.Find("CAM2")
  return g and g:GetComponent(Camera)
end
local function gamma(v) local l = lens() local e = l and l:GetComponent(Effect_scr) if e and e.Effect_mat then e.Effect_mat:SetFloat("_GAMMA", v) end end
local function filter_(n) PlayerPrefs.SetInt("AEST", n) local l = lens() local a = l and l:GetComponent(Aestheticcc_scr) if a then a:ChangeStyle(n) end end
local function music(v) local m = GameObject.Find("MUSE") local s = m and m:GetComponent(MUSE_scr) if s then s:SetVol(v) end end
local function fov(v) local p = me() if p then p.CAM1.fieldOfView = v p.CAM2.fieldOfView = v end end
local function hand(left) local p = me() if p then p.HANDS.transform.localScale = vec(left and -0.5 or 0.5, 0.5, 0.5) end end
--- What the game reads only when it puts its bars on screen.
local function bars(c) if me() and c.Current_Gameplay_State == 0 and c.MENU.current_menu == 1 then c.MENU:LoadMenu() end end

-- ---------------------------------------------------------------- the size of the picture

local sizes, chosen, mode                                                          -- the last two: picked, not applied yet
local shape = config({ stretched = false, cursor = 1, fps = 0 }, "lunacid.screen")
picture_shape = shape                                                              -- look.lua reads how the mouse should be read
core.stretch(shape.stretched)
core.cursor_size(shape.cursor or 1)
ui.sounds(shape.menus or 0.6)
core.undo(function() core.stretch(false) end)
local function all_sizes()
  if sizes then return sizes end
  sizes = { { 640, 360 }, { 640, 480 }, { 1280, 720 } }
  local seen = {}
  for _, s in ipairs(sizes) do seen[s[1] .. "x" .. s[2]] = true end
  for _, r in each(Screen.resolutions) do local k = r.width .. "x" .. r.height if not seen[k] then seen[k] = true sizes[#sizes + 1] = { r.width, r.height } end end
  table.sort(sizes, function(a, b) return a[1] * a[2] < b[1] * b[2] end)
  return sizes
end
local function here() for i, s in ipairs(all_sizes()) do if s[1] == Screen.width and s[2] == Screen.height then return i end end end

--- The game remembers a number: -1 to -3 for its small ones, otherwise the place in Unity's list, counted its way (every size once).
local function number_of(w, h)
  if w == 1280 and h == 720 then return -1 elseif w == 640 and h == 360 then return -2 elseif w == 640 and h == 480 then return -3 end
  local n, seen = 0, {}
  for _, r in each(Screen.resolutions) do local k = r.width .. "x" .. r.height if not seen[k] then if r.width == w and r.height == h then return n end seen[k] = true n = n + 1 end end
  return -1
end

--- The game's settings and what draws one of them. Nothing while the game is still loading them.
local function tools(g)
  local c = sys()
  local d = c and c.CURRENT_SYS_DATA
  if not d then g:note("The game is still loading its settings.") return end
  local function pick(label, field, names, apply, base)                             -- base: what the first one is written as
    local was = d[field] - (base or 0) + 1
    local now = g:choice(label, names, was)
    if now ~= was then d[field] = now - 1 + (base or 0) if apply then apply(now - 1 + (base or 0)) end keep() end
  end
  local function switch(label, field, on, off, apply, note)
    local was = d[field] == on
    local now = g:toggle(label, was, note and { note = note } or nil)
    if now ~= was then d[field] = now and on or off if apply then apply(now) end keep() end
  end
  local function slide(label, field, a, b, step, show, apply)
    local v = g:slider(label, d[field], a, b, step, show, NORMAL[field])
    if v ~= d[field] then d[field] = v if apply then apply(v) end keep() end
  end
  return c, d, pick, switch, slide
end

-- ---------------------------------------------------------------- the frame limit
-- The game knows 60, 30, its screen's own rate and three slow ones (SETTING_EX7). Everything else is ours: shape.fps is 0 for the game's, -1 for none.
local GAME_RATES = { [30] = 1, [60] = 0 }
local RATES = { 30, 60, 75, 90, 100, 120, 144, 160, 165, 170, 175, 180, 200, 240, 280, 300, 360, 390, 480, 500, 540, 600 }
local NAMED = { { "My screen", 2 }, { "No limit", -1 }, { "KFII, 17", 3 }, { "KFIII, 20", 4 }, { "KFIV, 24", 5 } }
local LEAST, MOST = 10, 1000
local rates_open, typed = false, nil
--- The game sets its own limit on every level, so ours is put back. In the background performance.lua may have its own.
local function hold_limit()
  if shape.fps == 0 or not Application.isFocused then return end
  local waits = picture_waits and picture_waits() or 1                             -- "Wait for the screen": 1 is up to us
  if waits == 1 and QualitySettings.vSyncCount ~= 0 then QualitySettings.vSyncCount = 0 end
  if Application.targetFrameRate ~= shape.fps then Application.targetFrameRate = shape.fps end
end
every(0.5, hold_limit, true)
local function limit_name(d)
  if shape.fps > 0 then return tostring(shape.fps) end
  if shape.fps < 0 then return "No limit" end
  for n, at in pairs(GAME_RATES) do if d.SETTING_EX7 == at then return tostring(n) end end
  for _, n in ipairs(NAMED) do if d.SETTING_EX7 == n[2] then return n[1] end end
  return "60"
end
local function set_limit(c, d, n, named)
  typed, rates_open = nil, false
  local at = named or GAME_RATES[n]
  if at and at >= 0 then shape.fps = 0 d.SETTING_EX7 = at keep() c:SetFPS()
  else shape.fps = named or clamp(round(n), LEAST, MOST) hold_limit() end
end
local function frame_limit(g, c, d)
  local now = limit_name(d)
  local entered, text = false, nil
  g:row({ 11, 3.99, 5.08, 0.93 }, function() end, function(g) g:space(7) g:text("Frame limit", { title = true }) end,
    function(g) text, entered = g:input("", typed or now, { max = 9 }) end,
    function(g) if g:button(rates_open and "▲" or "▼", { on = rates_open, tip = "All of them" }) then rates_open = not rates_open end end)
  if text ~= (typed or now) then typed = text end
  if typed and (entered or not ui.typing()) then                                   -- Enter or a click somewhere else takes it
    local n = tonumber(typed:match("%d+"))
    if n and typed ~= now then set_limit(c, d, n) else typed = nil end
  end
  if typed then g:note("Any number from " .. LEAST .. " to " .. MOST .. ", then Enter.") end
  if rates_open then
    local all = {}
    for _, n in ipairs(RATES) do all[#all + 1] = { tostring(n), n } end
    for _, n in ipairs(NAMED) do all[#all + 1] = { n[1], nil, n[2] } end
    local function cell(x) return function(g) if x and g:button(x[1], { on = x[1] == now, height = 30 }) then set_limit(c, d, x[2], x[3]) end end end
    local function line(from, to, wide) local w, f = {}, {} for i = from, from + wide - 1 do w[#w + 1] = 1 f[#f + 1] = cell(i <= to and all[i] or nil) end g:row(w, unpack(f)) end
    for i = 1, #RATES, 6 do line(i, #RATES, 6) end
    line(#RATES + 1, #RATES + 3, 3) line(#RATES + 4, #all, 3)
    g:note("A number of your own: click the box above and type it.")
  end
  if shape.fps ~= 0 and QualitySettings.vSyncCount > 0 then g:note("\"Wait for the screen\" under Rendering is on, so the screen decides.") end
end

function page.video(g)
  local c, d, pick, _, slide = tools(g)
  if not c then return end
  g:title("Screen")
  local now, was = here(), window_mode.now()
  mode = window_mode.choice(g, mode or was)
  chosen = chosen or now or 1
  chosen = g:choice("Resolution", map(all_sizes(), function(s) return s[1] .. " x " .. s[2] end), chosen)
  local wide = g:toggle("Stretched", shape.stretched, { note = "No black bars: everything is pulled to the edges of your screen. For full screen" })
  if wide ~= shape.stretched then shape.stretched = wide core.stretch(wide) end
  local _, wrong = core.stretch()
  if wrong then g:text(wrong, { size = 14, color = "bad" }) end
  if (chosen ~= now or mode ~= was) and not window_mode.busy() then
    if g:button("Apply", { style = "primary" }) then
      local s, resized = all_sizes()[chosen], chosen ~= now
      window_mode.try({ mode = mode, w = resized and s[1] or Screen.width, h = resized and s[2] or Screen.height }, function(is)
        local c = sys()                                                            -- another level may have come up while it asked
        local d = c and c.CURRENT_SYS_DATA
        if not d then return end
        d.SETTING_FULL = is.mode <= 2 and 1 or 0
        if resized then d.SETTING_RES = number_of(is.w, is.h) c.RES_TO_APPLY = Vector2(is.w, is.h) end
        keep()
      end, function(stays) mode = nil if not stays then chosen = nil end end)
    end
  end
  pick("Quality", "SETTING_QUALITY", QUALITY, function(n) QualitySettings.SetQualityLevel(n) end)
  frame_limit(g, c, d)

  g:title("Picture")
  pick("Filter", "SETT_FILTER", FILTERS, filter_)
  slide("Gamma", "SETT_GAMMA", 0.5, 2, 0.05, "%", gamma)
  slide("Field of view", "FOV", 30, 100, 0.01, nil, fov)
end

function page.audio(g)
  local c, d, pick, _, slide = tools(g)
  if not c then return end
  slide("Volume", "SETT_VOL", 0, 1, 0.01, "%", function(v) AudioListener.volume = v PlayerPrefs.SetFloat("Volume", v) end)
  local loud = 1 - d.SETT_MUSE                                                   -- the game writes down how much is missing
  local v = g:slider("Music", loud, 0, 1, 0.01, "%", 1)
  if v ~= loud then d.SETT_MUSE = 1 - v music(1 - v) keep() end
  shape.menus = g:slider("Menu sounds", shape.menus or 0.6, 0, 1, 0.01, "%", 0.6)
  ui.sounds(shape.menus)
  pick("Footsteps", "SETTING_EX0", STEPS, function() local p = me() local s = p and p:GetComponentInChildren(Player_Feet) if s then s:Reload() end end)
end

function page.gameplay(g)
  local c, d, pick, switch, slide = tools(g)
  if not c then return end
  slide("Sensitivity", "SENS", 1, 50, 0.1)
  local every_ = g:toggle("Read the mouse for every picture", shape.mouse ~= false, { note = "Off: 50 times a second and dragging behind, the way the game does it" })
  if every_ ~= (shape.mouse ~= false) then shape.mouse = every_ end
  local steer, raw = core.steer(), every_ and shape.raw ~= false
  g:disabled(not every_, function(g)
    local now = g:toggle("Raw input", raw, { note = not every_ and "Needs the setting above" or raw and not steer.Listening and "Windows doesn't let the game listen, so the engine's numbers count"
      or "Only what the mouse itself sends: no pointer speed, no acceleration from Windows. Off: what the game's engine makes of it" })
    if every_ and now ~= raw then shape.raw = now end
  end)
  switch("Look upside down", "INVERT", -1, 0)
  pick("Weapon hand", "SETT_LEFT_HAND", { "Right", "Left" }, function(n) hand(n == 1) end)
  slide("Head bobbing", "SETT_BOB", 0, 2, 0.05, "%")
  local shake = d.SETTING_EX8 + 1
  local s = g:slider("Shaking", shake, 0, 3, 0.05, "%", 1)
  if s ~= shake then d.SETTING_EX8 = s - 1 keep() end
  switch("Always run", "SETTING_RUN", 0, 1)
  pick("Your top speed", "SETTING_EX6", SPEED, function() if me() then c:SetSpd() end end)
  local hard = round(d.SETTING_DIFF * 2)
  local x = g:slider("Damage you take", hard, -5, 10, 1, function(v) v = v / 2 return v > 1 and string.format("x %.1f", v) or v < -1 and string.format("/ %.1f", -v) or "normal" end, 0)
  if x ~= hard then d.SETTING_DIFF = x / 2 keep() end
  switch("Legacy mode", "SETTING_EX9", 1, 0, function() if me() then c:SetSpd() end end, "Turning like a tank, half as fast, and swords reach three times as wide")
end

--- What's on the screen, and the pointer.
function page.general(g)
  local c, d, pick, switch = tools(g)
  if not c then return end
  g:title("On screen")
  local big = g:slider("Mouse pointer", shape.cursor or 1, 0.3, 2.5, 0.05, "%", 1)
  if big ~= shape.cursor then shape.cursor = big core.cursor_size(big) end
  pick("Compass", "SETTING_COMPASS", COMPASS, function() bars(c) end)
  switch("Bars and slots", "SETTING_HUD", 0, 1, function() bars(c) end)
  switch("Health of enemies", "SETTING_NPC_HEALTH", 0, 1, function() bars(c) end)
end

local sure = 0
function page.finish(g)
  local c = sys()
  local d = c and c.CURRENT_SYS_DATA
  if not d then return end
  g:row({ 1, 1 }, function(g)
    if g:button("The game's settings back to normal") then
      c.CURRENT_SYS_DATA = Save.ResetSYS(d)
      shape.fps, typed = 0, nil
      local n = c.CURRENT_SYS_DATA
      n.SETTING_RES, n.SETTING_FULL = d.SETTING_RES, d.SETTING_FULL              -- the window stays the size it is
      filter_(n.SETT_FILTER) gamma(n.SETT_GAMMA) fov(n.FOV) hand(false) music(n.SETT_MUSE) AudioListener.volume = n.SETT_VOL QualitySettings.SetQualityLevel(n.SETTING_QUALITY)
      c:SetFPS() if me() then c:SetSpd() end bars(c) keep()
    end
  end, function(g)
    -- the inventory had this one, too. On a server there's Disconnect.
    local t = mods.get("lunacid.together")
    local alone = me() ~= nil and (not t or not t.in_story or t.in_story())
    if alone and g:button(Time.unscaledTime < sure and "Really? Only saved things stay" or "Quit to the title screen", { style = "danger" }) then
      if Time.unscaledTime >= sure then sure = Time.unscaledTime + 4 return end
      sure = 0
      if due then write() end
      local m = c.MENU
      local load = m.ITEMS[40]:GetComponent(Level_Load_Effect)
      load.LEVEL = "MainMenu" m.current_menu = -1 m:LoadMenu() Hold_Data.HD = nil load.gameObject:SetActive(true)
    end
  end)
end

return page
