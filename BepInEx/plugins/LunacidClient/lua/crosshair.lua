-- Your own crosshair. Personal, so the host has no say in it.
local crosshair = {}
local C = old.Crosshair or {}
local function num(k, d) return tonumber(C[k]) or d end
local s = config({ style = C.Style or "Default", red = num("Red", 1), green = num("Green", 1), blue = num("Blue", 1), opacity = num("Opacity", 1), size = num("Size", 1), dot = (C.CenterDot or ""):lower() == "true", dot_size = num("CenterDotSize", 1) }, "lunacid.combat.crosshair")
-- What came with 2.16, for those who don't have it yet: exactly what the crosshair looked like until then. Size made the lines thicker and the gap wider as well.
for k, v in pairs{ thick = 2 * s.size, gap = 3 * s.size, outline = true, outline_thick = 0.8, outline_opacity = 0.5 * s.opacity } do if s[k] == nil then s[k] = v end end
crosshair.settings = s

local Look = import("LunacidLua.Raster+Look")
local image, sprite, pixels, pw, ph               -- the game's own crosshair
local preview, preview_frame = nil, -10
local hit_at, hit_crit, hit_momentum = -10, false, false
--- Somebody's blow landed: the four little strokes, bigger or red for special hits.
function crosshair.hit(crit, momentum) hit_at, hit_crit, hit_momentum = Time.time, crit == true, momentum == true end
local in_game                                     -- no window possible: draw it with the game's own GUI

--- The menu asks for the real thing on top of its preview box, in pixels from the top left.
function crosshair.preview(x, y) preview, preview_frame = { x, y }, Time.frameCount end

local function find()
  local p = me()
  local root = p and p.REDICLE
  local i = root and root.transform.childCount > 0 and root.transform:GetChild(0):GetComponent("UnityEngine.UI.Image")
  image = i or nil
  if not i then return false end
  if i.sprite ~= sprite then
    sprite, pixels = i.sprite, nil
    if sprite then
      local ok, px = pcall(overlay.sprite, sprite)
      if ok then pixels, pw, ph = px, math.floor(sprite.textureRect.width), math.floor(sprite.textureRect.height) end
    end
  end
  return i.gameObject.activeInHierarchy
end

local corners
local function measure(i)                         -- width in the game's pixels
  corners = corners or array("Vector3", 4)
  i.rectTransform:GetWorldCorners(corners)
  local canvas = i.canvas and i.canvas.rootCanvas
  local cam = canvas and canvas.renderMode ~= RenderMode.ScreenSpaceOverlay and canvas.worldCamera or nil
  local f = RectTransformUtility.WorldToScreenPoint
  return Vector2.Distance(f(cam, corners[0]), f(cam, corners[1]))
end

events.on("lateUpdate", function()
  local playing = find()
  local shown = preview ~= nil and Time.frameCount - preview_frame < 3
  local own_size = image and measure(image) or 0
  local ours = s.style ~= "Default" or (pixels and own_size > 3 and own_size < 800)
  if image then image.enabled = not ours end
  in_game = nil
  if not shown and not (playing and not ui.pointer()) or not ours and not shown then overlay.hide() return end

  -- real fullscreen hides every other window, so only there the game has to draw it
  local sharp, w, h = overlay.sharp(), Screen.width, Screen.height
  if sharp then local ok, a, b = overlay.measure() if ok then w, h = a, b else sharp = false end end
  -- as many pixels as the game has: nothing to gain, and a second window on top makes Windows mix the two for every picture, which feels uneven
  if w == Screen.width and h == Screen.height then sharp = false end
  local stretch = math.min(w / Screen.width, h / Screen.height)                              -- other shapes get black bars, not distortion
  local marker = not shown and Time.time - hit_at < 0.2
  local look = Look()
  look.Style = s.style look.Size = s.size look.DotSize = s.dot_size look.Dot = s.dot look.R = s.red look.G = s.green look.B = s.blue look.A = s.opacity look.Unit = h / 900
  look.Thick = s.thick look.Gap = s.gap look.Edge = s.outline and s.outline_thick or 0 look.EdgeA = s.outline_opacity
  look.Marker = marker and (hit_crit and 2 or 1) or 0 look.BigMarker = marker and hit_momentum
  if s.style == "Default" and pixels then look.Picture = pixels look.PictureW = pw look.PictureH = ph look.PictureSize = round((own_size > 3 and own_size or 32) * stretch * s.size) end
  local x, y = Screen.width / 2, Screen.height / 2
  if shown then x, y = preview[1], preview[2] end
  if sharp and overlay.show(look, round(w / 2 + (x - Screen.width / 2) * stretch), round(h / 2 + (y - Screen.height / 2) * stretch)) then return end
  overlay.hide()
  in_game = { overlay.picture(look), x, y, shown }
end)

-- in the game below the menus, the preview on top of the menu it belongs to
local function draw(top)
  if not in_game or in_game[4] ~= top or Event.current.type ~= EventType.Repaint then return end
  local t = in_game[1]
  GUI.DrawTexture(Rect(round(in_game[2]) - t.width / 2, round(in_game[3]) - t.height / 2, t.width, t.height), t)
end
events.on("gui", function() draw(false) end)
events.on("guiTop", function() draw(true) end)
core.undo(function() overlay.hide() if alive(image) then image.enabled = true end end)

return crosshair
