--[[ Custom maps.

     maps.add("Old Cellar", { spawn = vec(0, 1, 0), build = function(map) map:box(...) map:model("cellar.glb") end })
     maps.go("Old Cellar")

     A map borrows a level of the game for everything that isn't scenery: you, your hands, the menus, the
     music. That level's own scenery goes away before you see it, then build(map) puts yours there. Saving
     inside a map works. Without the mod the save opens in the borrowed level. ]]
maps = { all = {} }

local pending, current        -- the map on its way, and the one you're in
local keep = { CONTROL = 1, PLAYER = 1, MUSE = 1, HANDS = 1, NPC_SYS = 1 }
local donors = {}

--- Name of the custom map you're in, or nil.
function maps.current() return current and current.name or nil end

--[[ Options: base = "PITT_A1" (the borrowed level), spawn, yaw, sky (color), fog = { color, start, stop } or false,
     light (ambient color), music (sound file or clip), borrow = { "SEWER_A1" }, build(map), started(map), update(map, dt),
     sky_picture = "sky.jpg" (all around, twice as wide as high),
     models = { "level.glb" } (big files that build uses: they're read in small steps before the level changes, so nothing stands still) ]]
function maps.add(name, def)
  if maps.all[name] then error("there is a map called " .. name .. " already", 2) end
  local m = core.current()
  local x = copy(def) x.name = name x.mod = m x.base = def.base or "PITT_A1" x.spawn = def.spawn or vec(0, 1, 0)
  if x.models then
    local function at(f) return core.exists(f) and f or m and m.path(f) or f end
    x.models = copy(x.models)
    for i, f in ipairs(x.models) do x.models[i] = type(f) == "table" and { at(f[1]), shader = f.shader } or at(f) end
  end
  maps.all[name] = x
  core.undo(function() maps.all[name] = nil end)
  return x
end

local coming                 -- the map whose files are being read right now: { x, far }
--- The name of the map whose files are being read, and how far that is, 0 to 1. nil if there's none.
function maps.loading() if coming then return coming.x.name, coming.far and coming.far() or 0 end end
--- Stays where we are.
function maps.stay() coming = nil end

--- Reads what the map needs, then goes. Until then you stay in the level you're in.
local function first_read(x, go)
  local c = { x = x }
  coming = c
  c.far = assets.prepare(x.models or {}, function()
    if coming ~= c then return end
    coming = nil
    if maps.all[x.name] == x then go() end
  end)
end

--- The sky as a picture: a ball around you that's drawn before everything else. This shader knows no fog, shows both sides and leaves the depth alone.
local function dome(map, picture)
  local go = GameObject.CreatePrimitive("Sphere")
  go.name = "Sky"
  Object.DestroyImmediate(go:GetComponent(Collider))
  go.transform.localScale = Vector3.one * 2160
  local m, r = Material(Shader.Find("Sprites/Default")), go:GetComponent(Renderer)
  m.mainTexture = picture m.renderQueue = 1000
  r.sharedMaterial = m r.shadowCastingMode = "Off" r.receiveShadows = false
  go.transform:SetParent(map.root.transform, true)
  local function follow() if alive(map.player) then go.transform.position = map.player.transform.position end end
  follow()
  core.component(go, { LateUpdate = follow })
end

--- Goes there. Also works for the game's own levels.
function maps.go(name, at, yaw)
  local x = maps.all[name]
  if not x then return game.go(name, at, yaw) end
  local d = game.data()
  if not d then return false end
  first_read(x, function() if game.data() then pending = x game.go(x.base, at or x.spawn, yaw or x.yaw or 0) end end)
  return true
end

--- For whoever has put the character into Hold_Data already: opens a map or a level, nothing else.
function maps.load(name)
  local x = maps.all[name]
  if not x then SceneManager.LoadScene(name) return end
  first_read(x, function() pending = x SceneManager.LoadScene(x.base) end)
end

-- a map's name works wherever the game takes the name of a level
for _, f in ipairs{ "LoadScene", "LoadSceneAsync" } do
  hook.before(SceneManager, f, { "String" }, function(_, call)
    local x = maps.all[call[1]]
    if not x then return end
    if f == "LoadScene" and x.models then maps.load(x.name) return false end
    pending = x call[1] = x.base
  end)
end

-- ---------------------------------------------------------------- borrowing things from other levels

--[[ maps.borrow("SEWER_A1", { slime = "SLIME" })
     Takes copies of things out of another level: after this maps.borrowed.slime can be placed with map:put.
     Levels can only be opened one after another, so it happens on the way into the map. ]]
maps.borrowed = {}
local function pick(list)
  for key, name in pairs(list) do
    if not alive(maps.borrowed[key]) then
      local best
      for _, t in each(Resources.FindObjectsOfTypeAll(Transform)) do
        if t.gameObject.scene:IsValid() and t.name:lower():find(name:lower(), 1, true) and not t:IsChildOf(resources.shelf()) then
          if t.name == name then best = t break end                                 -- exactly that name first, then nearly, then one that contains it
          if not best or (t.name:lower() == name:lower() and best.name:lower() ~= name:lower()) then best = t end
        end
      end
      if best then
        local c = Object.Instantiate(best.gameObject, resources.shelf())
        c.name = best.name c:SetActive(true)
        maps.borrowed[key] = c
      else print("There is nothing called " .. name .. " in " .. SceneManager.GetActiveScene().name) end
    end
  end
end

local function need(x)
  for level, list in pairs(x.borrow or {}) do for key in pairs(list) do if not alive(maps.borrowed[key]) then return level, list end end end
end

-- ---------------------------------------------------------------- the map object

local Map = {}
Map.__index = Map

local function look(go, o)
  local r = go:GetComponent(Renderer)
  if not r then return end
  local m
  if is(o.material, Material) then m = o.material
  else
    m = Material(Shader.Find(o.shader or "Legacy Shaders/Diffuse") or Shader.Find("Standard") or r.sharedMaterial.shader)
    m.color = o.color or "#ffffff"
    if o.texture then m.mainTexture = type(o.texture) == "string" and assets.texture(o.texture, o.sharp == nil and "auto" or o.sharp) or o.texture m.mainTexture.wrapMode = "Repeat" end
    if o.tile then m.mainTextureScale = Vector2(o.tile[1], o.tile[2] or o.tile[1]) end
  end
  r.sharedMaterial = m
end

-- what footsteps and hits sound like: the game reads it from the tag
local function finish(self, go, o)
  o = o or {}
  go.transform:SetParent(self.root.transform, true)
  if o.name then go.name = o.name end
  if o.surface then local ok = pcall(function() go.tag = o.surface end) if not ok then print("no surface called " .. o.surface) end end
  if o.solid == false then for _, c in ipairs(components(go, Collider)) do Object.DestroyImmediate(c) end end
  return go
end

local function primitive(kind)
  return function(self, at, size, o)
    o = o or {}
    local go = GameObject.CreatePrimitive(kind)
    go.transform.position = at
    go.transform.localScale = type(size) == "number" and Vector3.one * size or size or Vector3.one
    go.transform.rotation = Quaternion.Euler(o.rotation or Vector3.zero)
    look(go, o)
    return finish(self, go, o)
  end
end
--- map:box(center, size, { color, texture, tile = {x, y}, rotation, surface, solid })
Map.box = primitive("Cube")
Map.ball = primitive("Sphere")
Map.pillar = primitive("Cylinder")
Map.ramp = function(self, from, to, width, o)
  o = copy(o or {})
  local d = to - from
  o.rotation = Quaternion.LookRotation(d).eulerAngles
  return self:box((from + to) * 0.5 - Quaternion.LookRotation(d) * vec(0, 0.1, 0), vec(width, 0.2, d.magnitude), o)
end

--- A room: floor, walls and ceiling around an inner space. doors = { north = true, ... } leaves a 3 m gap.
function Map:room(center, size, o)
  o = o or {}
  local t, h = 0.5, size.y
  local floor = copy(o) floor.texture = o.floor or o.texture floor.color = o.floor_color or o.color
  self:box(center + vec(0, -t / 2, 0), vec(size.x + 2 * t, t, size.z + 2 * t), floor)
  if o.ceiling ~= false then self:box(center + vec(0, h + t / 2, 0), vec(size.x + 2 * t, t, size.z + 2 * t), o) end
  local doors = o.doors or {}
  local function wall(at, along, len, open)
    local function piece(from, to, y0, y1)
      local mid, l = (from + to) / 2, to - from
      if l > 0.01 and y1 - y0 > 0.01 then self:box(at + along * mid + vec(0, (y0 + y1) / 2, 0), along.x ~= 0 and vec(l, y1 - y0, t) or vec(t, y1 - y0, l), o) end
    end
    if open then
      local w = type(open) == "number" and open or 3
      piece(-len / 2, -w / 2, 0, h) piece(w / 2, len / 2, 0, h) piece(-w / 2, w / 2, math.min(3, h), h)
    else piece(-len / 2, len / 2, 0, h) end
  end
  wall(center + vec(0, 0, size.z / 2 + t / 2), vec(1, 0, 0), size.x + 2 * t, doors.north)
  wall(center + vec(0, 0, -size.z / 2 - t / 2), vec(1, 0, 0), size.x + 2 * t, doors.south)
  wall(center + vec(size.x / 2 + t / 2, 0, 0), vec(0, 0, 1), size.z, doors.east)
  wall(center + vec(-size.x / 2 - t / 2, 0, 0), vec(0, 0, 1), size.z, doors.west)
end

--- A .glb or .obj file, or any prefab. Every mesh becomes solid unless solid = false.
function Map:model(what, at, o)
  o = o or {}
  local go = Object.Instantiate(type(what) == "string" and assets.model(what, o.shader) or what, at or Vector3.zero, Quaternion.Euler(o.rotation or Vector3.zero))
  if o.scale then go.transform.localScale = go.transform.localScale * o.scale end
  if o.solid ~= false then
    core.solid(go)
  end
  return finish(self, go, o)
end

--- Light and fog, any time: map:air{ light = "#5050A0", fog = { "#101030", 20, 300 } }
function Map:air(o)
  if maps.map ~= self then return end
  if o.light then RenderSettings.ambientLight = o.light end
  if o.fog then RenderSettings.fogColor = o.fog[1] RenderSettings.fogStartDistance = o.fog[2] RenderSettings.fogEndDistance = o.fog[3] end
end

--- Copies something into the map: a prefab, a game path ("ENEMIES/..."), or the name of something borrowed.
function Map:put(what, at, o)
  o = o or {}
  local p = type(what) == "string" and (maps.borrowed[what] or Resources.Load(what)) or what
  if not p then print("There is nothing called " .. tostring(what)) return nil end
  local go = Object.Instantiate(p, resources.shelf())              -- asleep until it knows the new player
  local con, me = self.control, self.player
  -- what came from another level still points at the player of that level
  for _, c in ipairs(components(go, MonoBehaviour)) do
    for _, f in ipairs{ "CON", "Player", "PL" } do
      pcall(function()
        local v = f == "CON" and con or f == "PL" and me or nil
        if f == "Player" then local ok = pcall(function() c.Player = me.transform end) if not ok then c.Player = me.gameObject end elseif v then c[f] = v end
      end)
    end
  end
  go.transform.position = at or Vector3.zero
  go.transform.rotation = Quaternion.Euler(0, o.yaw or 0, 0)
  if o.scale then go.transform.localScale = go.transform.localScale * o.scale end
  -- somebody who walks gets up once it's known where
  if go:GetComponentInChildren(NavMeshAgent, true) and not (self.walked and core.nav_need(go)) then self.asleep = self.asleep or {} go:SetActive(false) table.insert(self.asleep, go) else go:SetActive(true) end
  go.transform:SetParent(self.root.transform, true)
  return go
end
local function wake(map)
  local l = map.asleep or {}
  map.asleep = nil
  for _, go in ipairs(l) do
    if alive(go) then if core.nav_need(go) then go:SetActive(true) else map.asleep = map.asleep or {} table.insert(map.asleep, go) end end
  end
end
events.on("navigation", function() if maps.map then wake(maps.map) end end)
-- the game's own way of making somebody, for a map so big that it's only worked out for those who are there
for class, f in pairs{ AI_simple = "Start", AI_companion = "Start", WalkAI = "Start", Basic_AI = "OnEnable", Advanced_AI = "OnEnable" } do
  hook.after(class, f, function(self) if maps.map then core.nav_need(self.gameObject) end end)
end

function Map:light(at, o)
  o = o or {}
  local go = GameObject("Light")
  go.transform.position = at
  local l = go:AddComponent(Light)
  l.type = o.type or "Point" l.color = o.color or "#FFD9A0" l.range = o.range or 12 l.intensity = o.intensity or 1.4
  if o.shadows then l.shadows = "Soft" end
  if o.rotation then go.transform.rotation = Quaternion.Euler(o.rotation) end
  if o.flicker then
    local base, t = l.intensity, math.random() * 100
    core.component(go, { Update = function() l.intensity = base * (1 - o.flicker * Mathf.PerlinNoise(Time.time * 6, t)) end })
  end
  return finish(self, go, o)
end
--- Light from far away, like the sun or the moon.
function Map:sun(rotation, o) o = copy(o or {}) o.type = "Directional" o.rotation = rotation o.intensity = o.intensity or 0.7 return self:light(Vector3.zero, o) end

--- Calls enter(map, zone) when the player walks in, leave when they walk out.
function Map:zone(at, size, enter, leave)
  local go = GameObject("Zone")
  go.transform.position = at
  go.layer = 2
  local c = go:AddComponent(BoxCollider)
  c.isTrigger = true c.size = size
  local function player(o) return o:GetComponentInParent(Player_Control_scr) == self.player end
  core.component(go, {
    OnTriggerEnter = function(z, o) if enter and player(o) then enter(self, z) end end,
    OnTriggerExit = function(z, o) if leave and player(o) then leave(self, z) end end,
  })
  return finish(self, go)
end

--- A way out: map:exit(at, size, "HUB_01", vec(0, 1, 0), yaw). Another custom map works too.
function Map:exit(at, size, level, to, yaw)
  local gone
  return self:zone(at, size, function() if not gone then gone = true maps.go(level, to, yaw) end end)
end

--- Something to use with the interact key while looking at it: map:use(gameObject, "Open", function(map, object) ... end)
local usable = {}
function Map:use(go, text, f) usable[#usable + 1] = { go = go, text = text, f = f, map = self } return go end
function Map:drop(kind, name, at) return content.drop(kind, name, at) end

--- Works out where enemies can walk. Happens by itself after build; call it again when you change the map later. On a big map it only
--- happens once somebody is there who walks, and next to the game, so they may stand still for a while first.
function Map:navigation()
  local ok = core.nav{ root = self.root, clear = true }
  self.walked = true
  wake(self)
  return ok
end

local function aimed()
  if #usable == 0 or not game.playing() then return nil end
  local hit = game.look(3)
  if not hit then return nil end
  for _, u in ipairs(usable) do if alive(u.go) and (hit.collider.transform == u.go.transform or hit.collider.transform:IsChildOf(u.go.transform)) then return u end end
end
events.on("sceneLoaded", function(_, _, additive) if not additive then usable = {} end end, -2000)
hook.before("Player_Control_scr", "OnActivate", function() local u = aimed() if u then u.f(u.map, u.go) return false end end)
ui.hud(function(g, w, h) local u = aimed() if u and u.text then g:write(w / 2 - 200, h * 0.62, 400, 30, u.text, { align = "center", size = 18 }) end end)
ui.hud(function(g, w, h)
  local name, far = maps.loading()
  if name then g:write(w / 2 - 200, h * 0.8, 400, 30, "Loading " .. name .. " " .. math.floor(far * 100) .. " %", { align = "center", size = 18 }) end
end)

-- ---------------------------------------------------------------- doors from the game's levels into maps

local gates = {}
--[[ maps.gate{ level = "HUB_01", at = vec(3, 0, 5), size = vec(2, 3, 2), to = "Old Cellar", spawn = nil, yaw = nil }
     Puts a way into one of the game's own levels. look = false hides the shimmer. ]]
function maps.gate(d)
  gates[#gates + 1] = d
  core.undo(function() for i, x in ipairs(gates) do if x == d then table.remove(gates, i) break end end end)
end

-- ---------------------------------------------------------------- arriving

local function open(x)
  current = x
  local scene = SceneManager.GetActiveScene()
  local map = setmetatable({ name = x.name, def = x }, Map)
  for _, r in ipairs(totable(scene:GetRootGameObjects())) do
    if not keep[r.name] and not r:GetComponentInChildren(CONTROL, true) and not r:GetComponentInChildren(Player_Control_scr, true) then core.leaving(r) r:SetActive(false) Object.Destroy(r) end
  end
  PlayerPrefs.SetInt("UNDETH", 0)                        -- the borrowed level's ghosts stay where they are
  map.control = Object.FindObjectOfType(CONTROL)
  map.player = map.control.PL
  map.root = GameObject(x.name)
  map.scene = scene
  -- the game was built without some of Unity's settings, so what isn't there is left alone
  local function try(on, k, v) pcall(function() on[k] = v end) end
  try(LightmapSettings, "lightmaps", array("LightmapData", 0))
  try(RenderSettings, "ambientMode", "Flat")
  try(RenderSettings, "ambientLight", x.light or "#3A3F52")
  try(RenderSettings, "fog", x.fog ~= false)
  if x.fog then
    try(RenderSettings, "fogMode", "Linear") try(RenderSettings, "fogColor", x.fog[1] or x.sky or "#0A0B12")
    try(RenderSettings, "fogStartDistance", x.fog[2] or 10) try(RenderSettings, "fogEndDistance", x.fog[3] or 80)
  end
  for _, c in ipairs(components(map.player, Camera)) do
    c.useOcclusionCulling = false                      -- worked out for the borrowed level, wrong for this one
    local far = x.sky_picture and 1200 or 600
    if c.farClipPlane < far then c.farClipPlane = far end               -- the borrowed level may be a small one
    if x.sky and c.clearFlags ~= CameraClearFlags.Nothing and c.clearFlags ~= CameraClearFlags.Depth then c.clearFlags = "SolidColor" c.backgroundColor = x.sky end
  end
  maps.map = map
  if x.sky_picture then local ok, e = pcall(function() dome(map, type(x.sky_picture) == "string" and assets.texture(x.sky_picture) or x.sky_picture) end) if not ok then print("no sky: " .. tostring(e)) end end
  if x.build then x.build(map) end
  map:navigation()
  if x.music then
    local clip = type(x.music) == "string" and assets.sound(x.music) or x.music
    for _, m in ipairs(game.all("MUSE_scr")) do for _, a in ipairs(components(m, AudioSource)) do a.clip = clip a.loop = true a:Play() end end
  end
  Physics.SyncTransforms()
  if x.started then after(0, function() if current == x then x.started(map) end end, true) end
  events.fire("mapLoaded", map)
  print("Welcome to " .. x.name)
end

-- Big models stay in memory only as long as their map is of use.
local held = {}
local function tidy(x)
  for i = #held, 1, -1 do
    local h = held[i]
    if h ~= x and (maps.all[h.name] ~= h or x and h.heavy) then
      table.remove(held, i)
      for _, f in ipairs(h.models) do if not x or type(f) == "table" or not contains(x.models or {}, f) then assets.drop(f) end end
    end
  end
  if x and x.models and not contains(held, x) then held[#held + 1] = x end
end

local onway             -- the map still waiting for things from other levels
local function run(x, f, ...)
  local ok, e = pcall(f, ...)
  if not ok then print((x.mod and x.mod.name or "") .. ": the map " .. x.name .. " broke: " .. tostring(e)) end
end

events.on("sceneLoaded", function(scene, name, additive)
  if additive then return end
  current = nil maps.map = nil coming = nil
  core.nav_forget()
  local x = onway or pending
  tidy(x)
  if not x then
    for _, d in ipairs(gates) do
      if d.level == name then
        local gone
        local go = GameObject("Gate")
        go.transform.position = d.at
        local c = go:AddComponent(BoxCollider) c.isTrigger = true c.size = d.size or vec(2, 3, 2)
        core.component(go, { OnTriggerEnter = function(_, o) if not gone and o:GetComponentInParent(Player_Control_scr) then gone = true maps.go(d.to, d.spawn, d.yaw) end end })
        if d.look ~= false then local l = go:AddComponent(Light) l.color = d.color or "#A78BFF" l.range = 5 l.intensity = 2.5 end
      end
    end
    return
  end
  pending = nil
  -- first a round through the levels that lend something
  if onway and x.borrow[name] then pick(x.borrow[name]) for key in pairs(x.borrow[name]) do maps.borrowed[key] = maps.borrowed[key] or false end end
  local level = need(x)
  if level and not donors[level .. x.name] then
    donors[level .. x.name] = true
    onway = x
    AudioListener.volume = 0
    x.hold = x.hold or Hold_Data.HD
    SceneManager.LoadScene(level)
    return
  end
  if onway then
    onway = nil
    for k in pairs(donors) do donors[k] = nil end
    Hold_Data.HD = x.hold x.hold = nil
    if name ~= x.base then pending = x SceneManager.LoadScene(x.base) return end
  end
  run(x, open, x)
end, -500)

events.on("update", function(dt) if current and current.update and maps.map then current.update(maps.map, dt) end end)

-- ---------------------------------------------------------------- saving inside a map

content.save_extra[#content.save_extra + 1] = {
  saving = function(out, _, call)
    maps.last = nil
    if not current then return end
    local p = call.POS
    out.map = { name = current.name, x = p.x, y = p.y, z = p.z, yaw = call.CON.PL and call.CON.PL.ROT.y or 0 }
    maps.last = out.map
    call.POS = vec(0.1, 1, 0)          -- where the borrowed level is safe to stand, in case the mod is gone next time
  end,
  loaded = function(f, d) maps.last = f.map and maps.all[f.map.name] and f.map or nil end,
}
events.on("loaded", function(d, slot) if d == nil or d.PLAYER_NAME == "NULL" then maps.last = nil end end, 1000)

-- Loading a save goes by the number of the level. If the save was made in a map, go there instead.
hook.before("Level_Load_Effect", "OnEnable", function(self)
  local m = maps.last
  if maps.all[self.LEVEL] then return end
  if m and self.Build_Override > 0 then
    local d
    for _, c in ipairs(game.all("CONTROL")) do d = c.CURRENT_PL_DATA end
    if d then d.POS_X = m.x == 0 and 0.01 or m.x d.POS_Y = m.y d.POS_Z = m.z d.ROT = m.yaw Hold_Data.HD = d end
    self.Build_Override = -1
    self.LEVEL = m.name
  end
end)
