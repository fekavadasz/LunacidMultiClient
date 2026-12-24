--[[ Settings > General > Stats overlay and Settings > Video > Rendering: numbers on the screen about how the game and the PC are doing, what draws the picture, what may cost less
     and what may look better. Everything starts as the game has it; whatever you haven't touched stays the game's business. ]]
local page = {}
local stats = config({ on = false, fps = true, low = true, frame = false, cpu = true, game = false, cpu_heat = false, gpu = true, gpu_heat = true, gpu_watt = false, gpu_clock = false, vram = false, ram = false, game_ram = false, ping = false,
  corner = 1, x = 12, y = 210, size = 15, back = 0.45, across = false, names = true, color = "", traffic = true, menus = true }, "lunacid.stats")
local GAMES = { lamps = 1, shadows = 1, shadow_far = 1, shadow_fine = 1, textures = 1, angle = 1, lod = 1, skin = 1, soft = 1, vsync = 1, idle = false, ray = 0, ray_walls = 0, ray_rough = 0.2, ray_detail = 2, room = 1, mirror = 0, mirror_blur = 1, mirror_detail = 2, glow = 0, glow_from = 0.75, shade = 0, metal = 0, smooth = 1 }
local look = config(GAMES, "lunacid.graphics")                                -- 1: as the game has it

-- ---------------------------------------------------------------- the numbers
local function gb(v) return string.format("%.1f", v / 1024) end
local function heat(warm, hot) return function(v) return v >= hot and 3 or v >= warm and 2 or 1 end end
local ROWS = {                                                                 -- key, short name, in the settings, what it says, how bad that is
  { "fps", "FPS", "Frames per second", function(m) return m.Fps > 0 and string.format("%d", round(m.Fps)) end, function(_, m) return m.Fps < 30 and 3 or m.Fps < 60 and 2 or 1 end },
  { "low", "1% LOW", "1% low", function(m) return m.Low > 0 and string.format("%d", round(m.Low)) end, function(_, m) return m.Low < 24 and 3 or m.Low < 50 and 2 or 1 end },
  { "frame", "FRAME", "Time per frame", function(m) return m.Frame > 0 and string.format("%.1f ms", m.Frame) end },
  { "cpu", "CPU", "CPU load", function(m) return m.Cpu >= 0 and round(m.Cpu) .. "%", m.Cpu end, heat(80, 95) },
  { "game", "GAME CPU", "CPU load, the game alone", function(m) return m.CpuGame >= 0 and round(m.CpuGame) .. "%", m.CpuGame end },
  { "cpu_heat", "CPU TEMP", "CPU temperature", function(m) return m.CpuHeat > 0 and round(m.CpuHeat) .. " C", m.CpuHeat end, heat(80, 92) },
  { "gpu", "GPU", "GPU load", function(m) return m.Gpu >= 0 and round(m.Gpu) .. "%", m.Gpu end },
  { "gpu_heat", "GPU TEMP", "GPU temperature", function(m) return m.GpuHeat > 0 and round(m.GpuHeat) .. " C", m.GpuHeat end, heat(78, 86) },
  { "gpu_watt", "GPU POWER", "GPU power", function(m) return m.GpuWatt >= 0 and round(m.GpuWatt) .. " W" end },
  { "gpu_clock", "GPU CLOCK", "GPU clock", function(m) return m.GpuClock >= 0 and round(m.GpuClock) .. " MHz" end },
  { "vram", "VRAM", "Video memory", function(m) return m.Vram >= 0 and gb(m.Vram) .. " / " .. gb(m.VramAll) .. " GB", m.VramAll > 0 and m.Vram / m.VramAll * 100 end, heat(85, 96) },
  { "ram", "RAM", "Memory", function(m) return m.Ram >= 0 and gb(m.Ram) .. " / " .. gb(m.RamAll) .. " GB", m.RamAll > 0 and m.Ram / m.RamAll * 100 end, heat(85, 95) },
  { "game_ram", "GAME RAM", "Memory, the game alone", function(m) return m.RamGame >= 0 and gb(m.RamGame) .. " GB" end },
  { "ping", "PING", "Ping", function() local t = mods.get("lunacid.together") if not t or not t.server then return nil end local ok, _, _, p = pcall(t.server) return ok and type(p) == "number" and p > 0 and round(p) .. " ms", ok and p end, heat(90, 180) },
}
local TRAFFIC = { "good", "#F2C14E", "bad" }
local lines, next_look, measured = {}, 0, nil
local function read()
  local m = core.gauge()
  lines, measured = {}, nil
  for _, r in ipairs(ROWS) do
    if stats[r[1]] then
      local s, v = r[4](m)
      if not s then lines[#lines + 1] = { r[2], "n/a", "dim" }
      else lines[#lines + 1] = { r[2], s, stats.traffic and r[5] and TRAFFIC[r[5](v or 0, m)] or stats.color ~= "" and stats.color or "text" } end
    end
  end
end
--- Draws the box and says how big it is.
local function box(g, x, y)
  local s = stats.size
  local high, pad = round(s * 1.35), round(s * 0.5)
  -- as wide as the letters really are
  local name, value = 0, round(s * 2)
  if measured ~= s then measured = s for _, l in ipairs(lines) do l.a, l.b = g:measure(l[1], { size = s }) + 2, g:measure(l[2], { size = s }) + 2 end end
  for _, l in ipairs(lines) do name, value = stats.names and math.max(name, l.a) or 0, math.max(value, l.b) end
  local gap = stats.names and round(s * 0.55) or 0
  local w, h
  if stats.across then
    w = pad
    for _, l in ipairs(lines) do l.w = (stats.names and l.a + gap or 0) + l.b + round(s * 1.2) w = w + l.w end
    h = high + pad
  else w, h = name + gap * 2 + value + pad * 2, high * #lines + pad end
  if not x then return w, h end
  if stats.back > 0 then g:rect(x, y, w, h, { color = string.format("rgba(12, 5, 20, %.2f)", stats.back) }) end
  local cx, cy = x + pad, y + pad / 2
  for _, l in ipairs(lines) do
    if stats.across then
      local n = stats.names and l.a + gap or 0
      if n > 0 then g:write(cx, cy, n + 40, high, l[1], { size = s, color = "dim", shadow = 0.8 }) end
      g:write(cx + n, cy, l.b + 40, high, l[2], { size = s, color = l[3], shadow = 0.8 }) cx = cx + l.w
    else
      if stats.names then g:write(cx, cy, name + 20, high, l[1], { size = s, color = "dim", shadow = 0.8 }) end
      g:write(cx + name + gap * 2 - 6, cy, value + 6, high, l[2], { size = s, color = l[3], align = "right", shadow = 0.8 }) cy = cy + high
    end
  end
  return w, h
end
ui.hud(function(g, w, h)
  if not stats.on then return end
  if Time.unscaledTime >= next_look then next_look = Time.unscaledTime + 0.5 read() end
  if #lines == 0 or not stats.menus and (ui.open() or ui.pointer()) then return end
  local bw, bh = box(g)
  local c = stats.corner
  local x = (c == 1 or c == 4) and stats.x or (c == 3 or c == 6) and w - bw - stats.x or (w - bw) / 2 + stats.x
  local y = c <= 3 and stats.y or h - bh - stats.y
  box(g, clamp(round(x), 0, math.max(0, w - bw)), clamp(round(y), 0, math.max(0, h - bh)))
end, false, true)
events.on("sceneLoaded", function() if stats.on then core.gauge():Forget() end end)

-- ---------------------------------------------------------------- how it's drawn
-- name, what it's kept as, the choices, what they are for Unity, and where that goes. The first choice leaves it to the game.
local AF, SQ, SR, SW = import("UnityEngine.AnisotropicFiltering"), import("UnityEngine.ShadowQuality"), import("UnityEngine.ShadowResolution"), import("UnityEngine.SkinWeights")
local GAME = "The game's"
local KNOBS = {
  { "Lamps on every surface", "lamps", { GAME, "0", "1", "2", "4", "8" }, { false, 0, 1, 2, 4, 8 }, "pixelLightCount", "How many lights a wall gets for real. The rest are only estimated." },
  { "Shadows", "shadows", { GAME, "Off", "Hard", "Soft" }, { false, SQ.Disable, SQ.HardOnly, SQ.All }, "shadows" },
  { "Shadow distance", "shadow_far", { GAME, "15 m", "30 m", "60 m", "120 m" }, { false, 15, 30, 60, 120 }, "shadowDistance" },
  { "Shadow detail", "shadow_fine", { GAME, "Low", "Medium", "High", "Very high" }, { false, SR.Low, SR.Medium, SR.High, SR.VeryHigh }, "shadowResolution" },
  { "Wait for the screen", "vsync", { GAME, "Off", "On" }, { false, 0, 1 }, "vSyncCount", "Off: a new picture as soon as it's ready. Smoother and quicker when your screen shows more pictures a second than the game makes." },
  { "Textures", "textures", { GAME, "Full", "Half", "Quarter", "Eighth" }, { false, 0, 1, 2, 3 }, "masterTextureLimit" },
  { "Textures at an angle", "angle", { GAME, "Blurry", "Sharp" }, { false, AF.Disable, AF.ForceEnable }, "anisotropicFiltering" },
  { "Detail far away", "lod", { GAME, "50%", "100%", "200%", "400%" }, { false, 0.5, 1, 2, 4 }, "lodBias" },
  { "Joints of bodies", "skin", { GAME, "Rough", "Fine" }, { false, SW.TwoBones, SW.FourBones }, "skinWeights" },
  { "Smoke and glow meet walls", "soft", { GAME, "Hard edge", "Softly" }, { false, false, true }, "softParticles" },
}
picture_waits = function() return look.vsync end                               -- game_page.lua holds the frame limit
local before = {}                                                              -- what the game had, to give it back
local level = -1
local function apply()
  local now = QualitySettings.GetQualityLevel()
  if now ~= level then before, level = {}, now end                              -- another quality brings its own numbers
  for _, k in ipairs(KNOBS) do
    local at, field = look[k[2]] or 1, k[5]
    if at > 1 and k[4][at] ~= nil then
      if before[field] == nil then before[field] = QualitySettings[field] end
      if QualitySettings[field] ~= k[4][at] then QualitySettings[field] = k[4][at] end
    elseif before[field] ~= nil then QualitySettings[field] = before[field] before[field] = nil end
  end
end
local SOLID = -bit32.bor(0xFE, 0x400, 0x800, 0xF000) - 1                        -- the same walls and floors camera.lua knows
local shining, next_apply = nil, 0
local function light(name, d) local v = look[name] if v == nil then return d end return v end
local rest_limit
events.on("lateUpdate", function()
  if Time.unscaledTime >= next_apply then next_apply = Time.unscaledTime + 0.5 apply() end
  -- in the background the PC may do something else
  if look.idle and not Application.isFocused then if rest_limit == nil then rest_limit = Application.targetFrameRate Application.targetFrameRate = 30 end
  elseif rest_limit ~= nil then Application.targetFrameRate = rest_limit rest_limit = nil end
  local p = me()
  local cam = p and p.CAM1
  local want = light("ray", 0) > 0 or light("room", 1) == 2 or light("mirror", 0) > 0 or light("glow", 0) > 0 or light("shade", 0) > 0 or light("metal", 0) > 0 or light("smooth", 1) > 1
  if not cam or not want then if shining then shining:Look(nil, 0, 0) shining = nil end return end
  shining = core.shine()
  shining.Mirror, shining.Blur, shining.Detail = light("mirror", 0), light("mirror_blur", 1), light("mirror_detail", 2)
  shining.Glow, shining.GlowFrom, shining.Shade, shining.Metal, shining.Smooth = light("glow", 0), light("glow_from", 0.75), light("shade", 0), light("metal", 0), light("smooth", 1) - 1
  shining.Ray, shining.RayWalls, shining.RayRough, shining.RayDetail, shining.Room = light("ray", 0), light("ray_walls", 0), light("ray_rough", 0.2), light("ray_detail", 2), light("room", 1) == 2
  shining.Hands = p.HANDS
  shining:Look(cam, SOLID, 512)
end)
core.undo(function()
  for f, v in pairs(before) do QualitySettings[f] = v end
  if rest_limit ~= nil then Application.targetFrameRate = rest_limit end
  if shining then shining:Look(nil, 0, 0) end
end)

-- ---------------------------------------------------------------- the page
local API = { "Direct3D 11", "Vulkan", "Direct3D 12", "OpenGL" }              -- Gfx.cs counts them from 0
local CORNERS = { "Top left", "Top", "Top right", "Bottom left", "Bottom", "Bottom right" }
function page.overlay(g)
  stats.on = g:toggle("Show the stats", stats.on)
  g:title("What")
  local m = core.gauge()
  for _, r in ipairs(ROWS) do
    local s = r[4](m)
    stats[r[1]] = g:toggle(r[3] .. (s and "   " .. s or "   n/a"), stats[r[1]])
  end
  g:note("n/a: your PC doesn't tell. Windows keeps the CPU's own temperature to itself, so this is the sensor of the mainboard, and many boards have none. Temperature, power and clock of the GPU come from NVIDIA's driver; other cards only show their load.")
  g:title("Where")
  stats.corner = g:choice("Place", CORNERS, stats.corner)
  stats.x = g:slider("From the side", stats.x, stats.corner % 3 == 2 and -600 or 0, 600, 1, nil, 12)
  stats.y = g:slider(stats.corner <= 3 and "From the top" or "From the bottom", stats.y, 0, 500, 1, nil, 210)
  g:title("How")
  stats.across = g:choice("Shape", { "A list", "One line" }, stats.across and 2 or 1) == 2
  stats.size = g:slider("Size", stats.size, 10, 32, 1, nil, 15)
  stats.back = g:slider("Dark behind it", stats.back, 0, 1, 0.05, "%", 0.45)
  stats.names = g:toggle("Names", stats.names)
  stats.traffic = g:toggle("Green, yellow, red", stats.traffic, { note = "By how good or bad the number is" })
  local c = g:colors({ "#ffffff", "#d6c8f2", "#7fe08a", "#6fe8ff", "#ffd75e", "#ff8a3d", "#ff6078", "#c48bff" })
  if c then stats.color = string.format("#%02X%02X%02X", round(c.r * 255), round(c.g * 255), round(c.b * 255)) end
  stats.menus = g:toggle("Over menus too", stats.menus)
  if g:button("Back to normal") then stats.corner, stats.x, stats.y, stats.size, stats.back, stats.across, stats.names, stats.color, stats.traffic, stats.menus = 1, 12, 210, 15, 0.45, false, true, "", true, true end
end
local function knobs(g, first, last)
  for i = first, last do
    local k = KNOBS[i]
    local was = look[k[2]] or 1
    local now = g:choice(k[1], k[3], was)
    if now ~= was then look[k[2]] = now next_apply = 0 end
    if k[6] then g:note(k[6]) end
  end
end
local function slide(g, name, key, d, a, b, step, show) local was = light(key, d) local v = g:slider(name, was, a, b, step, show, GAMES[key]) if v ~= was then look[key] = v end return v end
local function set(t) for k, v in pairs(GAMES) do if t[k] ~= nil then look[k] = t[k] else look[k] = v end end next_apply = 0 end
function page.rendering(g)
  g:title("What draws the picture")
  local gfx = core.gfx()
  local now = g:choice("Rendering API", API, gfx.Want + 1) - 1
  if now ~= gfx.Want and not (now == 1 and not gfx.Here) then gfx.Want = now end
  if not gfx.Here then
    if gfx.Busy then g:text(string.format("Getting Vulkan... %d%%", round(gfx.Progress * 100)), { color = "accent" })
    elseif g:button("Add Vulkan: get DXVK 2.7.1, 10 MB, from github.com") then gfx:Fetch() end
  end
  if gfx.Want ~= gfx.Running then
    g:text("Counts from the next start.", { color = "accent", gap = 4 })
    if g:button("Restart the game now", { style = "primary" }) then gfx:Restart() end
  end
  g:note("Direct3D 11 is what the game was made for. Direct3D 12 is built into the engine, but was still young in this version of it. Vulkan (DXVK) and OpenGL (WineD3D) are translators; OpenGL is likely the slowest. Try them and look at your 1% low. If the game doesn't come up with one, the start after that is Direct3D 11 again.")
  if gfx.Problem then g:text(gfx.Problem, { size = 14, color = "bad" }) end
  g:text("Drawing right now: " .. API[gfx.Running + 1], { size = 14, gap = 2 })
  g:text(SystemInfo.graphicsDeviceName .. ", " .. string.format("%.0f GB", SystemInfo.graphicsMemorySize / 1024), { size = 14, color = "dim", gap = 2 })
  g:text(SystemInfo.graphicsDeviceVersion .. (SystemInfo.graphicsMultiThreaded and ", on a thread of its own" or ""), { size = 14, color = "dim" })
  g:row({ 1, 1, 1 }, function(g) if g:button("Fastest") then set{ lamps = 2, shadows = 2, textures = 3, angle = 2, lod = 2, skin = 2, soft = 2, vsync = 2, idle = true } end end,
    function(g) if g:button("The game's") then set{} end end,
    function(g) if g:button("Prettiest") then set{ lamps = 6, shadows = 4, shadow_far = 4, shadow_fine = 5, angle = 3, lod = 4, skin = 3, soft = 3, ray = 0.6, ray_walls = 0.25, glow = 0.35, shade = 0.6, metal = 0.7, smooth = 3 } end end)

  g:title("Reflections")
  local r = slide(g, "Ray tracing", "ray", 0, 0, 1, 0.05, function(v) return v == 0 and "off" or round(v * 100) .. "%" end)
  if r > 0 then
    slide(g, "Walls too", "ray_walls", 0, 0, 1, 0.05, function(v) return v == 0 and "off" or round(v * 100) .. "%" end)
    slide(g, "Polished to rough", "ray_rough", 0.2, 0, 1, 0.05, "%")
    look.ray_detail = g:choice("Ray detail", { "Low", "Normal", "High" }, light("ray_detail", 2))
  end
  g:note("Follows rays through the picture you see, so floors and walls reflect what's in it. What's outside the picture can't be reflected and fades. Low FPS? Turn it off: metal, reflections and glow below work without it.")
  local v = slide(g, "Mirror in the floor", "mirror", 0, 0, 1, 0.05, function(v) return v == 0 and "off" or round(v * 100) .. "%" end)
  if v > 0 then
    slide(g, "Wet to polished", "mirror_blur", 1, 0, 4, 0.25, function(v) return v < 0.6 and "polished" or v < 1.8 and "smooth" or v < 3 and "wet" or "dull" end)
    look.mirror_detail = g:choice("Its detail", { "Low", "Normal", "High" }, light("mirror_detail", 2))
  end
  g:note("Draws the level once more for the floor you're standing on, so it costs frames. It rests while ray tracing is on.")
  slide(g, "Shiny weapons", "metal", 0.7, 0, 1, 0.05, function(v) return v == 0 and "least" or round(v * 100) .. "%" end)
  look.room = g:choice("Metal reflects", { "A studio", "The room" }, light("room", 1))
  g:note("The studio is always bright and costs nothing. The room is what's really around you, drawn again and again, so it costs frames and is dark in dark places.")
  g:title("Light")
  v = slide(g, "Glow of bright things", "glow", 0, 0, 1, 0.05, function(v) return v == 0 and "off" or round(v * 100) .. "%" end)
  if v > 0 then slide(g, "Glows from", "glow_from", 0.75, 0.3, 1, 0.05, "%") end
  slide(g, "Shade in corners", "shade", 0, 0, 1, 0.05, function(v) return v == 0 and "off" or round(v * 100) .. "%" end)
  knobs(g, 1, 4)
  g:title("Picture")
  look.smooth = g:choice("Smooth edges", { "Off", "FXAA, cheap", "SMAA, better" }, light("smooth", 1))
  knobs(g, 5, 10)
  if shining and shining.Problem then g:text(shining.Problem, { size = 14, color = "bad" }) end
end
--- What the PC does besides, for Settings > General.
function page.rest(g)
  g:title("Besides")
  look.idle = g:toggle("Rest in the background", look.idle == true, { note = "30 frames a second while you're in another window" })
  if g:button("Tidy up the memory") then Resources.UnloadUnusedAssets() import("System.GC").Collect() ui.toast("Tidied up") end
end
return page
