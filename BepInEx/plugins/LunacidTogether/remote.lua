-- Another player: last known state plus an animated body made from their portrait.
local remote = {}
local Remote = class()

local EYES, FACE = 1, 1.72                         -- the game's camera above the player's pivot; the middle of the face on the unscaled model
local euler, sin = Quaternion.Euler, math.sin

function remote.new(id, info)
  local r = Remote()
  r.id, r.info = id, info
  r.tint = Color.HSVToRGB((id * 0.381 + 0.55) % 1, 0.45, 0.95)
  r.health, r.pos, r.yaw, r.pitch = 1, Vector3.zero, 0, 0
  r.swing_t, r.cast_t, r.hurt_t, r.kick_t, r.walk, r.run = 1, 1, 1, 1, 0, 0
  r.guard, r.charge, r.air, r.down, r.crouch, r.size, r.feet = 0, 0, 0, 0, 0, 1, -1
  r.art, r.weapon = "", ""
  r.untouchable = 0
  return r
end

function Remote:here() return self.info.Scene ~= "" and self.info.Scene == world.scene and me() ~= nil end
local function shrunk() return body.share end        -- the module body, wherever a local has the same name
local TALL = 1.97                                  -- the figure, before it's scaled
function Remote:plate() return self.feet + (2.12 - TALL * (1 - shrunk()) * self.crouch) * self.size end

function Remote:read(r)
  self.pos, self.yaw, self.pitch, self.health = r:vec3(), r:f32(), r:f32(), r:f32()
  local f = r:u8()
  self.block, self.charging, self.grounded, self.swims, self.crouched = f % 2 >= 1, f % 4 >= 2, f % 8 >= 4, f % 16 >= 8, f % 32 >= 16
  self.has_state = true
end

function Remote:read_look(r)
  local art, weapon = r:str(40), r:str(60)
  if art ~= self.art then self:destroy() end
  self.art, self.weapon, self.known = art, weapon, true
end

--- Fired a gun: the arms jump. Says where the barrel ends.
function Remote:shot() self.kick_t = 0 return self:muzzle() end
function Remote:muzzle()
  if not alive(self.model) then return alive(self.body) and self.body.position + vec(0, 0.5, 0) or self.pos end
  self:fresh()
  if self.muzzle_of ~= self.model then
    self.muzzle_of, self.barrel = self.model, nil
    for _, t in ipairs(components(self.model, Transform)) do if t.name == "MUZZLE" then self.barrel = t end end
  end
  return alive(self.barrel) and self.barrel.position or self.model.transform.position
end

function Remote:swing()
  self.swing_t = 0
  local w = alive(self.model) and self.model:GetComponent(Weapon_scr)
  local clips = w and w.Swing_snds
  if not clips or clips.Length == 0 or not alive(self.voice) then return end
  self.voice.pitch = 0.95 + math.random() * 0.1
  self.voice:PlayOneShot(clips[math.random(0, clips.Length - 1)])
end
function Remote:cast() self.cast_t = 0 end
function Remote:flinch() self.hurt_t = 0 end

-- ---------------------------------------------------------------- animation

function Remote:bend(bone, x, y, z) local b = self.bones[bone] if b then b.localRotation = euler(x, y or 0, z or 0) end end

function Remote:tick()
  if not self.has_state or not self.known or not self:here() then return end
  if not alive(self.body) then self:build() end
  if self.shown_weapon ~= self.weapon then self:show_weapon() end
  local dt, body = Time.deltaTime, self.body
  local k = self.mine and 1 or 1 - math.exp(-30 * Time.unscaledDeltaTime)          -- others jump from message to message, I don't
  local before = body.position
  local now = (before - self.pos).sqrMagnitude > 25 and self.pos or Vector3.Lerp(before, self.pos, k)
  body.position = now
  body.rotation = Quaternion.Slerp(body.rotation, euler(0, self.yaw, 0), k)

  local step = body:InverseTransformDirection(now - before)
  local len = math.sqrt(step.x * step.x + step.z * step.z)
  local speed = dt > 0 and math.min(len / dt, 12) or 0
  self.run = lerp(self.run, clamp(speed / 7, 0, 1), dt * 10)
  self.walk = self.walk + len * 2.4 * (step.z < -0.001 and -1 or 1)
  local function ease(name, on, rate) self[name] = approach(self[name], on and 1 or 0, dt * rate) return self[name] end
  local crouch = ease("crouch", self.crouched, 7)
  ease("guard", self.block, 12) ease("charge", self.charging, 9) ease("air", not self.grounded or self.swims, 8) ease("down", self.health <= 0, 4)
  self.swing_t = math.min(1, self.swing_t + dt * 2.8)
  self.cast_t = math.min(1, self.cast_t + dt * 1.8)
  self.hurt_t = math.min(1, self.hurt_t + dt * 3)

  self.kick_t = math.min(1, self.kick_t + dt * 7)
  -- the bones of somebody who can't be in the picture stay as they are until somebody looks, or shoots
  if core.sees(now) or alive(self.skin) and self.skin.isVisible then self:pose(k) else self.stale = true end

  local clock = Time.time
  if self.flashed ~= self.hurt_t then
    self.flashed = self.hurt_t
    local c = Color(1, lerp(0.25, 1, self.hurt_t), lerp(0.25, 1, self.hurt_t), 1)
    for _, m in ipairs(self.mats) do m.color = c end
  end
  local hit = self.hit
  hit.enabled = not self.mine and rules.pvp == true and self.health > 0
  local h = TALL * (1 - (1 - shrunk()) * crouch) * self.size
  if h ~= self.hit_height then self.hit_height = h hit.height = h hit.center = vec(0, self.feet + h * 0.5, 0) end
  local tag = clock < self.untouchable and "Untagged" or "FLESH"
  if not hit:CompareTag(tag) then hit.tag = tag end
end

--- Before anybody asks where a hand or the head is: it's where it belongs right now.
function Remote:fresh() if self.stale and alive(self.figure) then self:pose(1) if self.rig then self.rig:Fresh() end end end

--- Turns the bones the way the numbers from tick say. k: how much of the way the head and the cloak go at once.
function Remote:pose(k)
  self.stale = false
  local dt = Time.deltaTime
  local guard, charge, air, down, crouch = self.guard, self.charge, self.air, self.down, self.crouch
  local run, walk, swing, clock = self.run, self.walk, self.swing_t, Time.time
  -- how deep: as far as the hitbox shrinks. The hips go down by what the bent legs lose, so the feet stay on the floor.
  local deep = clamp((1 - shrunk()) / 0.3, 0, 1.3) * crouch
  local thigh, shin = math.rad(80 * deep), math.rad(45 * deep)
  local hips = 0.92 - (0.45 * math.cos(thigh) + 0.47 * math.cos(shin))
  local stride, breath = sin(walk) * 42 * run, sin(clock * 1.7 + self.id)
  for _, side in ipairs{ 1, -1 } do
    local n = side > 0 and "R" or "L"
    self:bend("Leg" .. n, lerp(-stride * side, side > 0 and -35 or 8, air) - 80 * deep)
    self:bend("Shin" .. n, lerp(math.max(0, sin(walk + side * 1.2) * side) * 55 * run + 3, side > 0 and 60 or 35, air) + 125 * deep)
  end
  -- right arm: rest, then block, charge and swing on top; negative X lifts the arm forward
  local arm, fore = -18 - stride * 0.35 + breath * 1.5, -52
  arm, fore = lerp(arm, -62, guard), lerp(fore, -78, guard)
  arm, fore = lerp(arm, -150, charge), lerp(fore, -40, charge)
  if swing < 1 then
    -- quick wind-up, fast cut, slow recovery
    if swing < 0.18 then local t = swing / 0.18 arm, fore = lerp(arm, -165, t), lerp(fore, -35, t)
    elseif swing < 0.45 then local t = (swing - 0.18) / 0.27 t = 1 - (1 - t) * (1 - t) arm, fore = lerp(-165, -28, t), lerp(-35, -8, t)
    else local t = Mathf.SmoothStep(0, 1, (swing - 0.45) / 0.55) arm, fore = lerp(-28, arm, t), lerp(-8, fore, t) end
  end
  local hold, kick, look = self.hold, sin(self.kick_t * math.pi) * 7, clamp(self.pitch, -60, 60)
  if hold == "rifle" or hold == "pistol" then
    -- both arms up, pointing where they look
    self:bend("ArmR", (hold == "rifle" and -48 or -78) + look - 24 * deep - kick, hold == "rifle" and 0 or -6, hold == "rifle" and 4 or 0)
    self:bend("ForeR", hold == "rifle" and -42 or -12)
  else
    if hold == "knife" then arm, fore = lerp(arm, arm - 14, 1 - guard), lerp(fore, fore - 14, 1 - guard) end
    self:bend("ArmR", arm, lerp(0, -35, guard), lerp(4, 0, charge))
    self:bend("ForeR", fore)
  end
  -- the left arm swings with the walk and throws spells
  local throw = sin(self.cast_t * math.pi)
  if hold == "rifle" or hold == "pistol" then
    self:bend("ArmL", lerp((hold == "rifle" and -66 or -74) + look - 24 * deep - kick, -95, throw), lerp(hold == "rifle" and 34 or 30, 0, throw))
    self:bend("ForeL", lerp(hold == "rifle" and -24 or -14, -8, throw))
  else
    self:bend("ArmL", lerp(stride * 0.8 + breath, -95, throw), 0, -5 - 6 * air)
    self:bend("ForeL", lerp(-14 - 20 * run, -8, throw))
  end
  local cut = swing < 1 and sin(swing * math.pi) or 0
  self:bend("Torso", 4 * run + 6 * cut + 24 * deep, sin(walk) * 5 * run - 16 * cut)
  local head = self.bones.Head
  head.localRotation = Quaternion.Slerp(head.localRotation, euler(clamp(self.pitch, -35, 30) * 0.7 - 20 * deep, 0, 0), k)
  local cloak = self.bones.Cloak
  if cloak then cloak.localRotation = Quaternion.Slerp(cloak.localRotation, euler(6 + 34 * run + 22 * air + sin(clock * 6 + self.id) * 5 * run, 0, 0), dt * 6) end
  self.figure.localPosition = vec(0, self.feet + math.abs(sin(walk)) * 0.035 * run + 0.15 * down - hips * self.size, -(self.back or 0))
  self.figure.localRotation = euler(-88 * down + (self.swims and 35 or 0), 0, 0)

  if self.rig then self.rig.Drop = hips end
end

-- ---------------------------------------------------------------- building

local function portrait(art)
  local list = con().MENU and con().MENU.C_ART
  if not list or list.Length == 0 then return nil end
  for _, s in each(list) do if s and s.name == art then return s end end
  return list[0]
end

local function material(tex)
  local s
  for _, n in ipairs{ "Standard", "Legacy Shaders/Diffuse", "Unlit/Texture", "Sprites/Default" } do s = Shader.Find(n) if s then break end end
  local m = Material(s)
  m.mainTexture = tex
  m:SetFloat("_Glossiness", 0.08) m:SetFloat("_Metallic", 0)
  return m
end

function Remote:build()
  local f = core.figure(portrait(self.art))
  local root = GameObject("LT_Player_" .. self.id)
  self.body = root.transform
  self.body.position = self.pos
  self.body.rotation = euler(0, self.yaw, 0)
  -- the root sits at the game's own player pivot so enemies aim right; the figure stands at foot level
  local cap = me():GetComponent(CapsuleCollider)
  self.feet = cap and cap.center.y - cap.height * 0.5 or -1
  self.figure = GameObject("Figure").transform
  self.figure:SetParent(self.body, false)
  self.figure.localPosition = vec(0, self.feet, 0)
  -- everybody's camera sits at the same height: size the body so its face is exactly there
  self.size = clamp((EYES - self.feet) / FACE, 0.8, 1.6)
  self.figure.localScale = Vector3.one * self.size
  local v = root:AddComponent(AudioSource)
  v.spatialBlend = 1 v.minDistance = 3 v.maxDistance = 40 v.rolloffMode = "Linear" v.volume = 0.7
  self.voice = v

  self.rig = nil
  self.bones, self.mats, self.flashed, self.hit_height, self.arms = {}, {}, nil, nil, {}
  local outfit, face = material(f.Outfit), f.Portrait and material(f.Portrait)
  self.mats[1], self.mats[2] = outfit, face
  for _, b in each(f.Bones) do
    local go = GameObject(b.Name)
    go.transform:SetParent(b.Parent == "" and self.figure or self.bones[b.Parent], false)
    go.transform.localPosition = b.Pivot
    self.bones[b.Name] = go.transform
    if b.Mesh then
      go:AddComponent(MeshFilter).sharedMesh = b.Mesh
      go:AddComponent(MeshRenderer).sharedMaterial = b.Portrait and face or outfit
    end
  end
  self.skin = self.bones.Torso:GetComponent(MeshRenderer)
  -- somebody with a model of their own: it stands where the figure would, and the figure stays for the hands
  local look = looks.all[self.art]
  if look and look.model then
    local ok, e = pcall(function()
      local go = Object.Instantiate(assets.model(look.model), self.figure)
      for _, c in ipairs(components(go, Collider)) do Object.DestroyImmediate(c) end
      self.rig = core.rig(go, self.figure, self.bones)                      -- bones we know: it moves like the figure
      if self.rig then go.transform.localScale = go.transform.localScale * look.scale
      else go.transform.localPosition = Vector3.zero go.transform.localRotation = euler(0, look.turn, 0) go.transform.localScale = go.transform.localScale * look.scale end
      for _, r in ipairs(components(go, Renderer)) do for _, m in each(r.materials) do self.mats[#self.mats + 1] = m end end
      for _, b in pairs(self.bones) do local r = b:GetComponent(MeshRenderer) if r then r.enabled = false end end
      self.skin = components(go, Renderer)[1]
    end)
    if not ok then print("The model of " .. self.art .. ": " .. tostring(e)) end
  end
  if not self.bones.Head then local h = GameObject("Head").transform h:SetParent(self.bones.Torso, false) self.bones.Head = h end
  self.shown_weapon = nil

  -- something for swords and spells to hit: same layer and tag as the game's enemies
  local h = GameObject("LT_Hitbox")
  h.layer = 11 h.tag = "FLESH"
  h:SetActive(false)
  h.transform:SetParent(self.body, false)
  self.hit = h:AddComponent(CapsuleCollider)
  self.hit.isTrigger = true self.hit.radius = 0.42
  local oh = h:AddComponent(OBJ_HEALTH)
  oh.DED = "" oh.type = 0
  local mult = {} for i = 1, 12 do mult[i] = 1 end
  oh.Damage_Mult = mult
  pvp.hitboxes[h:GetInstanceID()] = self.id
  h:SetActive(true)
end

--- The real first-person weapon, minus the first-person hand and everything that acts.
function Remote:show_weapon()
  self.shown_weapon = self.weapon
  if alive(self.model) then self.model:SetActive(false) end                   -- they'll take it out again
  self.model, self.hold = nil, nil
  if self.weapon == "" or self.weapon:find("[/\\.]") then return end
  local prefab = Resources.Load("WEPS/" .. self.weapon)
  if not prefab or not prefab:GetComponent(Weapon_scr) then return end
  local e = content.find("weapon", self.weapon)
  self.hold = e and e.hold
  local had = self.arms[self.weapon]
  if had and had.prefab == prefab and alive(had.go) then self.model = had.go had.go:SetActive(true) return end
  if had and alive(had.go) then Object.Destroy(had.go) end
  local go = Object.Instantiate(prefab, pvp.shelf())
  pvp.defang(go)
  for _, k in ipairs{ MonoBehaviour, AudioSource, Animation } do for _, c in ipairs(components(go, k)) do c.enabled = false end end
  for _, r in ipairs(components(go, Renderer)) do if r.name:sub(1, 4) == "HAND" or r.name == "Trails" then r.enabled = false end end
  for _, t in ipairs(components(go, Transform)) do t.gameObject.layer = 0 end              -- the original layer only shows in first person
  go.transform:SetParent(self.bones.HandR, false)
  local grip = go.transform:Find("GRIP")
  if grip then
    -- made for the fist, in metres: put the fist where the hand is, the barrel along the forearm
    go.transform.localScale = prefab.transform.localScale * 0.5
    go.transform.localRotation = Quaternion.LookRotation(vec(1, 0, 0), vec(0, 0, 1))
    go.transform.localPosition = go.transform.localRotation * vec(0, 0.065, 0)
    local left = grip:Find("LEFT_HAND")
    if left then left.gameObject:SetActive(false) end
  else
    go.transform.localPosition = Vector3.zero
    go.transform.localRotation = euler(100, 0, 0)                                         -- the forearm points forward, the blade up
    go.transform.localScale = prefab.transform.localScale * 0.55
  end
  go:SetActive(true)
  self.model, self.arms[self.weapon] = go, { go = go, prefab = prefab }       -- shortcut: all they ever held until the level changes; keep only the last few if somebody goes through hundreds
end

-- ---------------------------------------------------------------- where a bullet hits

--- Where a line comes closest to the bar from a to b. Returns how far along the line, and how close.
local function near(o, d, a, b)
  local ux, uy, uz = b.x - a.x, b.y - a.y, b.z - a.z
  local wx, wy, wz = o.x - a.x, o.y - a.y, o.z - a.z
  local uu, ud = ux * ux + uy * uy + uz * uz, ux * d.x + uy * d.y + uz * d.z
  local uw, dw = ux * wx + uy * wy + uz * wz, d.x * wx + d.y * wy + d.z * wz
  local k = uu - ud * ud
  local s = clamp(k > 1e-6 and (uw - ud * dw) / k or 0, 0, 1)
  local t = math.max(0, s * ud - dw)
  if uu > 1e-6 then s = clamp((uw + t * ud) / uu, 0, 1) end
  local x, y, z = wx + d.x * t - ux * s, wy + d.y * t - uy * s, wz + d.z * t - uz * s
  return t, math.sqrt(x * x + y * y + z * z)
end

--- What of this body a bullet from o in direction d (one long) touches first: "head", "body" or "legs", and how far away.
function Remote:zone(o, d, extra)
  if not alive(self.body) or self.health <= 0 then return nil end
  local k, b, rig = self.size, self.bones, self.rig
  -- nowhere near them: no need to look at every bone
  local c = self.body.position
  local _, far = near(o, d, c - vec(0, 1, 0), c + vec(0, 1, 0))
  if far > 2.5 * k + (extra or 0) then return nil end
  self:fresh()
  local function at(n) if rig then return rig:At(n) end return b[n].position end
  local up = self.figure.up
  local head = at("Head")
  local neck = head - up * (0.04 * k)
  local hips = rig and rig:At("Hips") or b.Torso.position
  local function foot(s) if rig then return rig:At("Foot" .. s) end return b["Shin" .. s]:TransformPoint(vec(0, -0.44, 0)) end
  local best, zone
  local function bar(name, p, q, r) local t, gap = near(o, d, p, q) if gap <= (r + (extra or 0)) * k and t > 0 and (not best or t < best) then best, zone = t, name end end
  -- the head wins where it overlaps the shoulders. A small head is a small target, a big one isn't.
  local tall = rig and clamp(rig.Skull, 0.2, 0.5) or 0.34
  local middle = head + up * (tall * 0.48 * k)
  bar("head", middle, middle, clamp(tall * 0.5, 0.12, 0.21))
  if zone then return zone, best end
  bar("body", hips, neck, 0.2)
  for _, s in ipairs{ "L", "R" } do
    bar("body", at("Arm" .. s), at("Fore" .. s), 0.08) bar("body", at("Fore" .. s), at("Hand" .. s), 0.07)
    bar("legs", at("Leg" .. s), at("Shin" .. s), 0.11) bar("legs", at("Shin" .. s), foot(s), 0.09)
  end
  return zone, best
end

function Remote:destroy()
  if not alive(self.body) then self.body = nil return end
  -- enemies park their "hunt" marker under whoever they chase: save it, and hand them back to us
  for _, h in ipairs(components(self.body, HuntPOS_Place)) do h.transform:SetParent(nil, true) end
  if me() then
    for _, ai in ipairs(game.all("AI_simple")) do
      if ai.Player == self.body then
        ai.Player = me().transform
        if ai.Alerted and ai.isActiveAndEnabled and ai.health > 0 then ai:TryAttack() end       -- moves its private target too
      end
    end
  end
  if alive(self.hit) then pvp.hitboxes[self.hit.gameObject:GetInstanceID()] = nil end
  for _, m in ipairs(self.mats or {}) do if alive(m) then Object.Destroy(m) end end
  Object.Destroy(self.body.gameObject)
  self.body, self.model, self.bones, self.rig, self.mats = nil, nil, nil, nil, {}
end

return remote
