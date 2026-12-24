--[[ Player versus player. The attacker decides whether a hit landed; the victim's own game applies it.
     Plain rules on their own; a combat mod can replace them through api.combat. ]]
local pvp = { safe = false, swinging = false, trigger = nil, spawn = nil, hitboxes = {}, flat = {} }

local CRIT, SPRINT, MELEE, KILLED = 1, 2, 4, 128
local KILL_CREDIT = 6
local SURFACES = { "ASH", "DEAD", "DIRT", "FIRE", "FLESH", "GHOST", "MAGIC", "METAL", "PAPER", "SLIME", "SNAIL", "SNOW", "STONE", "WATER", "WOOD" }

local struck = false
local hurt_at, safe_until = -10, -10
local attacker, taking, died

function pvp.protected() return Time.time < safe_until end
function pvp.delay() return api.combat and api.combat.delay() or 0.5 end
function pvp.reset() pvp.spawn, pvp.trigger, pvp.swinging, attacker = nil, nil, false, nil end

--- Look-only copy of one of the game's effects.
local shelf
local HARMLESS = { AfterForce = 1, Auto_Kill = 1, Rotate_Constant = 1, Light_Fade = 1, Random_Snd_scr = 1, Material_A_fade_scr = 1, SpriteAnimate = 1, Anim_Speed = 1, Bill_scr = 1, FULL_bill_scr = 1, Scale_Holder_Scr = 1 }
--- Inactive parent: whatever is made under it sleeps until it has been made harmless.
function pvp.shelf() if not alive(shelf) then local g = GameObject("LT_Nursery") g:SetActive(false) shelf = g.transform end return shelf end
function pvp.defang(go)
  for _, m in ipairs(components(go, MonoBehaviour)) do if not HARMLESS[typeof(m)] then m.enabled = false end end
  for _, c in ipairs(components(go, Collider)) do c.enabled = false end
  for _, b in ipairs(components(go, Rigidbody)) do if not b:GetComponent(AfterForce) then b.isKinematic = true end end
end
function pvp.effect(path, at, life, parent, rot)
  local p = Resources.Load(path)
  if not p then return nil end
  local go = Object.Instantiate(p, at, rot or Quaternion.identity, pvp.shelf())
  pvp.defang(go)
  go.transform:SetParent(parent, true)
  Object.Destroy(go, life or 3)
  return go
end

--- The sparks without the clang: for scripts that bring sounds of their own.
local function hush(go, quiet) if go and quiet then for _, a in ipairs(components(go, AudioSource)) do a:Stop() a.enabled = false end end end

local function flat(v) return vec(v.x, 0, v.z) end
local function hitbox_of(c) return c and pvp.hitboxes[c.gameObject:GetInstanceID()] end

-- ---------------------------------------------------------------- attacking

--[[ Which way a hit pushes. A shot can touch your shoulder, so where it is says nothing: things in flight push along
     their path, lingering fire and clouds push outwards, everything else pushes straight away from whoever did it. ]]
local function direction(what, from, victim)
  local away = victim - from
  if what then
    local body = what:GetComponentInParent(Rigidbody)
    local path = body and not body.isKinematic and flat(body.velocity) or Vector3.zero
    if what.Constant or what:GetComponentInParent(AI_companion) then away = victim - what.transform.position
    elseif path.sqrMagnitude > 9 then away = path end
  end
  return flat(away)
end

--- A weapon or spell of mine touched somebody. damage.x = amount, damage.y = element
function pvp.strike(id, box, damage)
  local p = me()
  if not session.Online or not rules.pvp or not p or damage.x <= 0 then return end
  -- enemy attacks pass through here too; the victim's own game already handles those
  if not pvp.swinging and (not pvp.trigger or pvp.trigger.EffectPlayer or pvp.trigger.OnlyPL) then return end
  struck = true
  local shot = not pvp.swinging and next(pvp.flat) and pvp.trigger.name or nil
  local flat_damage, weapon
  if shot then for n, x in pairs(pvp.flat) do if shot:find(x.shot, 1, true) then flat_damage, weapon = x.damage, n end end end
  if flat_damage then
    local dir = flat(direction(pvp.trigger, p.transform.position, box.transform.position)).normalized
    session:Send("hit", packet():f32(flat_damage):u8(0):vec3(dir):vec3(flat(p.transform.forward).normalized):u8(0):str(weapon):u8(2), id)
    return
  end
  local away = direction(not pvp.swinging and pvp.trigger or nil, p.transform.position, box.transform.position)
  local look = flat(p.transform.forward).normalized
  local s = { damage = damage.x, element = clamp(round(damage.y), 0, 7), flags = pvp.swinging and MELEE or 0, away = away.sqrMagnitude < 0.01 and look or away.normalized, look = look }
  if not api.combat then s.damage = s.damage * rules.damage elseif api.combat.attack(id, s) == false then return end
  session:Send("hit", packet():f32(s.damage):u8(s.element):vec3(s.away):vec3(s.look):u8(s.flags):str(""):u8(0), id)
end

-- ---------------------------------------------------------------- guns and knives of the scripts

local ZONES = { "head", "body", "legs" }
local SOLID = -bit32.bor(0xFE, 0x400, 0x800, 0xF000) - 1            -- walls, floors and things, but no water, players or enemies
local function tier(list, distance) for _, t in ipairs(list) do if distance <= t[1] then return t end end return list[#list] end

--[[ One bullet, or one stab. o = { from, dir, range, radius, tiers = { { up to how far, head, body, legs }, ... }, back, monsters, element, weapon, quiet }
     Damage counts for somebody with 100 health; whoever has more takes more. back: that much more from behind. Returns what it hit, or nil. ]]
function pvp.shoot(o)
  local p, c = me(), con()
  if not p or not c.EQ_WEP then return nil end
  local from, dir, far, wide = o.from, o.dir.normalized, o.range, o.radius
  local ok, wall = Physics.Raycast(from, dir, far, SOLID, "Ignore")
  local best, kind, who, zone, what = ok and wall.distance or far, ok and "wall" or nil, nil, nil, nil
  local plain_from, plain_dir = { x = from.x, y = from.y, z = from.z }, { x = dir.x, y = dir.y, z = dir.z }
  if session.Online then
    for id, r in pairs(remotes) do
      if r:here() and alive(r.body) then
        local z, at = r:zone(plain_from, plain_dir, wide)
        if z and at < best then best, kind, who, zone = at, "player", id, z end
      end
    end
  end
  -- enemies, crates and the like: whatever a sword could hit
  local mask = c.EQ_WEP.Mask.value
  for _, h in each(wide > 0 and Physics.SphereCastAll(from, wide, dir, far, mask) or Physics.RaycastAll(from, dir, far, mask)) do
    if h.distance < best + (kind == "wall" and 0.02 or 0) and not hitbox_of(h.collider) then
      local t = h.collider:GetComponent(OBJ_HEALTH)
      if t then best, kind, what = h.distance, "thing", h end
    end
  end
  if not kind then return nil end
  local at = from + dir * best
  local tag = kind == "player" and "FLESH" or kind == "thing" and what.collider.tag or wall.collider.tag
  local r = { kind = kind, distance = best, pos = at, normal = kind == "wall" and wall.normal or kind == "thing" and what.normal or dir * -1, player = who, zone = zone, surface = tag }
  r.material = kind == "player" and "flesh" or core.surface(kind == "thing" and what or wall)
  local surface = contains(SURFACES, tag)
  if surface then
    hush(pvp.effect("IMPACTS/IMPACT_" .. tag, at), o.quiet)
    if session.Online then session:Send("impact", packet():u8(surface):u8(o.quiet and 254 or 255):vec3(at)) end
  end
  local t = tier(o.tiers, best)
  if kind == "thing" then
    r.damage = t[3] * o.monsters
    what.collider:GetComponent(OBJ_HEALTH):Hurt(Vector2(r.damage, clamp(round(o.element), 0, 5)))
  elseif kind == "player" and rules.pvp then
    local z = contains(ZONES, zone)
    r.damage = t[z + 1]
    if o.back and o.back ~= 1 then
      local v = remotes[who].body.forward
      if v.x * dir.x + v.z * dir.z > 0.35 then r.damage, r.back = r.damage * o.back, true end
    end
    local away, look = flat(dir).normalized, flat(p.transform.forward).normalized
    session:Send("hit", packet():f32(r.damage):u8(0):vec3(away):vec3(look):u8(0):str(o.weapon):u8(z), who)
  end
  return r
end

--- Sound and sparks of a weapon hitting wood, stone, metal: looks along the line the game is about to swing, before what it hits gets destroyed.
local function clang(w)
  local cam = Camera.main
  if not session.Online or w.type ~= 0 or not cam or not con() then return end
  local radius = con().CURRENT_SYS_DATA.SETTING_EX8 == 1 and 0.3 or 0.1
  local ok, hit = Physics.SphereCast(cam.transform.position, radius, cam.transform.forward, w.WEP_REACH, w.Mask.value)
  if not ok or not hit.transform then return end
  local surface = contains(SURFACES, hit.transform.tag)
  local element = hit.transform:GetComponent(OBJ_HEALTH) and w.WEP_ELEMENT <= 5 and w.WEP_ELEMENT or 255
  if not surface and element == 255 then return end
  session:Send("impact", packet():u8(surface or 255):u8(element):vec3(hit.point))
end

function pvp.read_impact(r)
  local surface, element, at = r:u8(), r:u8(), r:vec3()
  if SURFACES[surface] then hush(pvp.effect("IMPACTS/IMPACT_" .. SURFACES[surface], at), element == 254) end
  if element <= 5 then pvp.effect("IMPACTS/WEP_ELM_" .. element, at) end
end

-- These two say who is behind the damage a hitbox is about to receive.
hook.before("Weapon_scr", "Attack", function(w) pvp.swinging, struck = true, false clang(w) end)
hook["finally"]("Weapon_scr", "Attack", function(w)
  -- Players can stand inside each other, and Unity's sweeps ignore what they start in, so a sword swung at point-blank range would miss.
  local p = me()
  if not struck and p and w.type == 0 and p.CAM1 and session.Online and rules.pvp then
    local eye = p.CAM1.transform.position
    for _, c in each(Physics.OverlapSphere(eye, 0.15, 2048, "Collide")) do
      local id = hitbox_of(c)
      if id then
        if c:CompareTag("FLESH") then pvp.effect("IMPACTS/IMPACT_FLESH", eye + p.CAM1.transform.forward * 0.6) end
        pvp.strike(id, c, Vector2(w.USED_WEP_DAMAGE, w.WEP_ELEMENT))
        break
      end
    end
  end
  pvp.swinging = false
end)

hook.before("Damage_Trigger", "Hurt", function(t)
  pvp.trigger = t
  if casts.ghost_of(t) then t.force = 0 end                          -- the game's own shove; ours comes with the hit
end)
hook["finally"]("Damage_Trigger", "Hurt", function() pvp.trigger = nil end)

-- A copied fireball appears inside its caster's body here. Don't let it blow up on them.
local function on_caster(t, call)
  local g = casts.ghost_of(t)
  if g and hitbox_of(call[1]) == g.owner then return false end
end
hook.before("Damage_Trigger", "OnTriggerEnter", on_caster)
hook.before("Damage_Trigger", "OnTriggerStay", on_caster)

hook.after("Weapon_scr", "OnFire", function(_, call) if call.ran and call.state == 1 then mybody.swing() if session.Online then session:Send("swing") end end end)
hook.after("Magic_scr", "Cast", function(_, call) if call.ran then mybody.cast() end end)

-- ---------------------------------------------------------------- getting hit

local function hit(sender, s)
  local p, c = me(), con()
  if not rules.pvp or not p or p.GOD or pvp.safe or pvp.protected() or not session.Players[sender] then return end
  if c.Current_Gameplay_State == -100 or s.damage <= 0 then return end                                      -- dead or changing area
  local gun = s.weapon ~= nil and s.weapon ~= ""
  if gun then
    -- its numbers are for 100 health, and nothing you wear or are changes them
    local d, sys = c.CURRENT_PL_DATA, c.CURRENT_SYS_DATA.SETTING_DIFF
    local k = p.damage_mult * lerp(1, 2, d.PLAYER_L / 100) * c.NORMAL_MULT * (sys > 1 and sys or sys < -1 and -1 / sys or 1)
    s.element = 0
    s.damage = math.min(s.damage, 1000) * c.PLAYER_MAX_HP / 100 / (k > 0.001 and k or 1)
  end
  if api.combat then if api.combat.accept(sender, s) == false then return end
  elseif not gun then
    if Time.time - hurt_at < pvp.delay() then return end
    s.damage = math.min(s.damage, c.PLAYER_MAX_HP * 0.6)
  end
  hurt_at, attacker = Time.time, sender
  local blocked, guard = c.EQ_WEP and c.EQ_WEP.block_state == 1, p.damage_mult
  if blocked and api.combat and not gun then p.damage_mult = api.combat.block() end
  local trigger = pvp.trigger
  pvp.trigger, taking, died = nil, true, false
  local ok, e = pcall(function() p:Hurt(Vector2(s.damage, s.element > 5 and 0 or s.element)) end)
  taking, pvp.trigger = false, trigger
  if blocked then p.damage_mult = guard end
  if not ok then print(e) end
  if not gun and not died and c.CURRENT_PL_DATA.PLAYER_H > 0 then
    if api.combat then api.combat.push(s) elseif p.BODY then p.BODY.velocity = p.BODY.velocity + s.away * 6 + vec(0, 3, 0) end
  end
  p:StartShake(gun and 0.12 or 0.2, gun and 4 or 8)
  events.fire("together.hit", sender, s, died)
  session:Send("event", packet():str("hit"):str(json.encode({ sender, round(s.damage, 0.1), died == true }, false)), 0)
  session:Send("hit_result", packet():u8(bit32.bor(s.flags, died and KILLED or 0)):str(s.weapon or ""):u8(s.zone or 0), sender)
end

function pvp.take(sender, r) hit(sender, { damage = r:f32(), element = r:u8(), away = r:vec3(), look = r:vec3(), flags = r:u8(), weapon = r:str(60), zone = r:u8() }) end

--- A friend's fire or bomb, touched here on my own screen.
function pvp.take_spell(owner, damage, trigger)
  local p = me()
  if not session.Online or not rules.pvp or not p then return end
  local away = direction(trigger, api.body(owner) or trigger.transform.position, p.transform.position)
  local s = { damage = damage.x, element = clamp(round(damage.y), 0, 7), away = away.normalized, look = Vector3.zero, flags = 0 }
  if not api.combat then s.damage = s.damage * rules.damage else api.combat.attack(EVERYONE, s) end
  hit(owner, s)
end

function pvp.read_result(sender, r, victim)
  local f, weapon, zone = r:u8(), r:str(60), r:u8()
  if weapon ~= "" then events.fire("together.landed", sender, weapon, ZONES[zone], bit32.band(f, KILLED) ~= 0) return end
  if victim then victim.untouchable = Time.time + pvp.delay() end
  if victim and bit32.band(f, CRIT) ~= 0 and alive(victim.body) then pvp.effect("EFFECTS/CRIT", victim.body.position + vec(0, 0.4, 0)) end
  if api.combat then api.combat.landed(sender, bit32.band(f, 127)) end
end

local next_hurt = 0
hook.before("Player_Control_scr", "Hurt", function(_, call)
  if pvp.safe and call.damage.x > 0 then return false end            -- me.safe of a server's script. Healing comes through here as well
  local g = pvp.trigger and casts.ghost_of(pvp.trigger)
  if not g then return end
  pvp.take_spell(g.owner, call.damage, pvp.trigger)                  -- a friend's fire or bomb: only hurts with PvP on
  return false
end)
hook.after("Player_Control_scr", "Hurt", function(p, call)
  if not session.Online or not call.ran or call.damage.x < 0.5 or Time.time < next_hurt or p.GOD then return end      -- skips poison ticks and healing
  next_hurt = Time.time + 0.2
  mybody.flinch()
  session:Send("hurt")
end)

-- ---------------------------------------------------------------- dying

--- On a server nobody loses progress to the last save: back on your feet at the spawn, with everything kept.
hook.before("Player_Control_scr", "Die", function(p)
  if join.stage ~= "playing" or p ~= me() or p.GOD then return end
  local killer = attacker and (taking or Time.time - hurt_at <= KILL_CREDIT) and attacker or nil
  died, attacker = true, nil
  if killer then
    session:Send("kill", packet():u8(killer))
    kill_feed(killer, session.MyId)
  end
  session:Send("event", packet():str("died"):str(json.encode({ killer }, false)), 0)
  join.revive()
  session:Send("event", packet():str("respawn"):str("[]"), 0)
  events.fire("together.respawned")
  safe_until = Time.time + 3
  return false
end)

return pvp
