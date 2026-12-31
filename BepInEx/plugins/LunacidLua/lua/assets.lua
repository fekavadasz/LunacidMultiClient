-- Pictures, sounds, models and Unity asset bundles from a mod's own folder, and replacing the game's.
assets = {}

local function file(name)
  if core.exists(name) then return name end
  local m = core.current()
  local f = m and m.path(name) or name
  if not core.exists(f) then error("there is no file " .. name .. (m and " in " .. m.name or ""), 3) end
  return f
end

local cache, broken = {}, {}
local function cached(kind, name, make)
  local f = file(name)
  local k = kind .. f
  if alive(cache[k]) then return cache[k] end
  if broken[k] then error(broken[k], 0) end                           -- a file that can't be read doesn't get better by reading it 60 times a second
  local ok, x = pcall(make, f)
  if not ok then broken[k] = tostring(x) error(x, 0) end
  cache[k] = x
  return x
end

--- The file is a different one now: the next one who asks gets the new version.
function assets.forget(name)
  local n = name:gsub("\\", "/"):lower()
  for k in pairs(broken) do if k:gsub("\\", "/"):lower():sub(-#n) == n then broken[k] = nil end end
  for k in pairs(cache) do if k:gsub("\\", "/"):lower():sub(-#n) == n then cache[k] = nil end end
end

--- PNG or JPG. sharp = true keeps pixel art crisp, "auto" does so up to 256 pixels across.
function assets.texture(name, sharp) return cached("t" .. tostring(sharp), name, function(f) return core.texture(f, sharp) end) end

--- A sprite from a picture file or a texture.
function assets.sprite(t, sharp)
  if type(t) == "string" then return cached("s" .. tostring(sharp), t, function(f) return assets.sprite(core.texture(f, sharp)) end) end
  return Sprite.Create(t, Rect(0, 0, t.width, t.height), Vector2(0.5, 0.5), 100)
end

--- WAV, OGG or MP3.
function assets.sound(name) return cached("a", name, core.sound) end

--- A 3D model (.obj with its .mtl, or .glb) as a prefab. Copy it with Object.Instantiate.
function assets.model(name, shader)
  return cached("m" .. (shader or ""), name, function(f)
    if f:lower():match("%.glb$") then return core.glb(f, shader) end
    return core.obj(f, shader)
  end)
end

--- Reads .glb files ahead over many frames, so the picture doesn't stand still: assets.prepare({ "level.glb", { "sky.glb", shader = "Unlit/Texture" } }, done). Once done is
--- called, assets.model has them at once, or says what's wrong. Returns a function that says how far it is, 0 to 1.
function assets.prepare(list, done)
  local files, at, far = {}, 0, nil
  for i, x in ipairs(list) do files[i] = type(x) == "table" and { file(x[1]), x.shader } or { file(x) } end
  local function next_one()
    at = at + 1
    local f, shader = files[at] and files[at][1], files[at] and files[at][2]
    if not f then far = nil done() return end
    local k = "m" .. (shader or "") .. f
    if alive(cache[k]) or broken[k] or not f:lower():match("%.glb$") then return next_one() end
    far = core.glb_soon(f, shader, function(model, wrong)
      if model then cache[k] = model else broken[k] = tostring(wrong) end
      next_one()
    end)
  end
  next_one()
  return function() return clamp((at - 1 + (far and far() or 0)) / math.max(1, #files), 0, 1) end
end

--- Nobody needs this model any more: its pictures and meshes go as well. Whatever still shows it turns blank.
function assets.drop(name)
  local k = type(name) == "table" and "m" .. (name.shader or "") .. name[1] or "m" .. name
  if cache[k] then core.glb_drop(cache[k]) cache[k] = nil end
end

--- Head and shoulders of a model as a picture, for a character nobody made a portrait of.
function assets.portrait(name, turn) return cached("p", name, function() return core.portrait(assets.model(name), turn or 0) or error("nothing to see in " .. name, 0) end) end

--- A Unity asset bundle (made with Unity 2020.3.4f1). bundle:LoadAsset("name")
function assets.bundle(name)
  return cached("b", name, function(f)
    local b = AssetBundle.LoadFromFile(f)
    if not b then error("couldn't open the bundle " .. name .. ". It has to be made with Unity 2020.3", 0) end
    core.undo(function() if alive(b) then b:Unload(false) end end)
    return b
  end)
end

--- A picture drawn in code: assets.paint(64, 64, function(x, y) return r, g, b, a end), y counts from the bottom.
function assets.paint(w, h, f, sharp)
  local t = Texture2D(w, h, TextureFormat.RGBA32, false)
  for y = 0, h - 1 do for x = 0, w - 1 do local r, g, b, a = f(x, y) t:SetPixel(x, y, Color(r, g, b, a or 1)) end end
  t.filterMode = sharp and FilterMode.Point or FilterMode.Bilinear
  t:Apply()
  return t
end

--- Plays a sound: assets.play(clip, position or nil, volume, how far it carries)
function assets.play(clip, at, volume, far)
  if type(clip) == "string" then clip = assets.sound(clip) end
  local go = GameObject("LL_Sound")
  local a = go:AddComponent(AudioSource)
  a.clip = clip a.volume = volume or 1
  if at then go.transform.position = at a.spatialBlend = 1 a.minDistance = far and far / 10 or 3 a.maxDistance = far or 40 a.rolloffMode = "Linear" end
  a:Play()
  Object.Destroy(go, clip.length + 0.2)
  return a
end

-- ---------------------------------------------------------------- replacing what's in the game

local swaps = { texture = {}, mesh = {}, sound = {}, sprite = {} }
local busy = false

local function apply()
  if next(swaps.texture) then
    for _, m in each(Resources.FindObjectsOfTypeAll(Material)) do
      if m:HasProperty("_MainTex") then
        local t = m.mainTexture
        local new = t and swaps.texture[t.name]
        if new and alive(new) then m.mainTexture = new end
      end
    end
  end
  if next(swaps.mesh) then
    for _, f in each(Resources.FindObjectsOfTypeAll(MeshFilter)) do
      local m = f.sharedMesh
      local new = m and swaps.mesh[m.name]
      if new and alive(new) then f.sharedMesh = new end
    end
  end
  if next(swaps.sound) then
    for _, a in each(Resources.FindObjectsOfTypeAll(AudioSource)) do
      local c = a.clip
      local new = c and swaps.sound[c.name]
      if new and alive(new) then local on = a.isPlaying a.clip = new if on then a:Play() end end
    end
  end
  if next(swaps.sprite) then
    for _, i in each(Resources.FindObjectsOfTypeAll("UnityEngine.UI.Image")) do
      local s = i.sprite
      local new = s and swaps.sprite[s.name]
      if new and alive(new) then i.sprite = new end
    end
  end
end

local function later() if busy then return end busy = true after(0, function() busy = false apply() end, true) end
events.on("sceneLoaded", later, 100)

local function swap(kind, load)
  return function(name, with)
    if type(with) == "string" then with = load(with) end
    swaps[kind][name] = with
    core.undo(function() swaps[kind][name] = nil end)
    later()
  end
end
--- assets.replace_texture("name in the game", "mine.png"). Everything that uses it changes, in every level.
assets.replace_texture = swap("texture", assets.texture)
assets.replace_sound = swap("sound", assets.sound)
assets.replace_sprite = swap("sprite", assets.sprite)
assets.replace_mesh = swap("mesh", function(f) return components(assets.model(f), MeshFilter)[1].sharedMesh end)
