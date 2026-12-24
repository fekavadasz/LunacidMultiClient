--[[ Shares enemies, breakables and levers. The first player in an area owns it and runs the real enemies. Everybody
     else's copies are puppets that follow the owner's snapshots. Hits on YOU are always judged on your own screen, so
     lag never hits you unfairly. ]]
local world = { scene = "", taken = {}, dying = 0 }
local SNAPSHOT = 1 / 12
local ENEMY_BYTES, PACKET = 34, 447

local ids                                          -- SceneIndex: the same number for the same object on every PC
local enemies, by_ai = {}, {}                      -- by number, by instance
local props, prop_by_id, bosses, phases = {}, {}, {}, {}
local drops, drop_ids, rolls, spawned, spawn_total, nested = {}, {}, {}, {}, 0, {}
local dead, broken, pulled = {}, {}, {}
local replaying = false                            -- playing back something from the network: don't echo it
local asked, next_snapshot = nil, 0
local scene_hash = 0

local function hash(h, s) return core.hash(h, s) end
local function in_scene() local p = session.Online and session.Me return p and world.scene ~= "" and p.Scene == world.scene end
local function owner() if not in_scene() then return nil end local o = session:OwnerOf(world.scene) return o >= 0 and o or nil end
local function say(kind, to, w) session:Send(kind, w, to or EVERYONE) end
local function begin() return packet():u32(scene_hash) end
function world.ready() return in_scene() end

local function is_alive(e) return alive(e.ai) and not StaticFuncs.IS_NULL(e.ai.Dead) end
local function find(ai) return ai and by_ai[ai:GetInstanceID()] end
local function is_puppet(ai) local e = find(ai) return e and e.puppet end
local function id_of(c) return c and ids and ids:id_of(c) end
local function thing(id, class) return ids and ids:component(id, class) end

local function add_enemy(id, ai)
  if enemies[id] then return nil end
  local t = ai.transform
  local e = { id = id, ai = ai, agent = ai:GetComponent(NavMeshAgent), body = ai:GetComponent(Rigidbody), t = t, follow = Follower(t), last_net = 0, since = 0, last_hit = -10, sent_clip = -1, sent_at = 0 }
  e.clips = Clips(t.childCount > 0 and t:GetChild(0):GetComponent(Animation) or nil)
  enemies[id], by_ai[ai:GetInstanceID()] = e, e
  return e
end

--- Has to run before the level starts moving things.
function world.index()
  enemies, by_ai, props, prop_by_id, bosses, phases = {}, {}, {}, {}, {}, {}
  drops, drop_ids, rolls, spawned, spawn_total, nested = {}, {}, {}, {}, 0, {}
  dead, broken, pulled = {}, {}, {}
  world.scene, world.taken, world.dying, asked = "", {}, 0, nil
  local name = here_name()
  scene_hash = hash(2166136261, name)
  ids = SceneIndex(name)
  for _, x in ipairs(ids:with(AI_simple)) do add_enemy(x.id, x.component) end
  bosses = ids:with(Boss)
  for _, x in ipairs(ids:with(Rigidbody)) do
    local b = x.component
    local layer = b.gameObject.layer
    if not x.actor and not b.isKinematic and (layer == 0 or layer == 16) then
      local p = { id = x.id, body = b, at = b.transform.position, rot = b.transform.rotation, till = 0 }
      props[#props + 1], prop_by_id[x.id] = p, p
    end
  end
  print(name .. ": " .. count(enemies) .. " enemies, " .. ids.Count .. " objects, " .. #props .. " loose props")
end

-- ---------------------------------------------------------------- who runs the enemies

local function set_target(ai, t)
  local before = ai.Player
  if before == t then return end
  ai.Player = t
  if ai.Target == before or not ai.Target then ai.Target = t end
end
local function use_me(ai) local p = me() if p then set_target(ai, p.transform) end end

local function set_puppet(e, on)
  if e.puppet == on or (not e.puppet and not on) then return end
  e.puppet = on
  e.follow:reset() e.clips:forget()
  e.since = Time.unscaledTime
  if not is_alive(e) then return end
  local ai, started = e.ai, e.ai.Animate ~= nil
  if on then
    e.agent_was = e.agent and e.agent.enabled
    if e.agent then e.agent.enabled = false end
    if e.body then e.was_kinematic = e.body.isKinematic e.body.isKinematic = true end          -- no gravity fighting the snapshots
    ai:StopAllCoroutines()
    ai.Alerted = false ai.Aggressive = false ai.state = 0
    use_me(ai)
    -- its sight check keeps running and is forwarded to the owner, so the enemy notices you from your own position
    if started and ai.isActiveAndEnabled then ai:StartCoroutine(ai:CHECK_FOR_AI()) end
  else
    if e.agent and e.agent_was then e.agent.enabled = true end
    if e.body then e.body.isKinematic = e.was_kinematic end
    use_me(ai)
    if started and ai.isActiveAndEnabled and (not e.agent or e.agent.isOnNavMesh) then
      local docile = ai.DOCILE
      ai:Forget()                                                                            -- clean restart from idle; it also clears DOCILE
      ai.DOCILE = docile
    end
  end
end

function world.refresh_authority()
  local o = owner()
  local puppet = o ~= nil and o ~= session.MyId
  for _, e in pairs(enemies) do e.since = Time.unscaledTime set_puppet(e, puppet) end
  if not puppet then asked = nil return end
  if asked == o then return end
  asked = o                                                                                  -- new here: ask what already died, broke or got pulled
  session:Send("state_request", nil, o)
end

-- ---------------------------------------------------------------- the owner's loop

local function retarget(e)
  if not e.ai.Alerted or Time.time < (e.next_target or 0) or not me() then return end
  e.next_target = Time.time + 1
  local here, now = e.t.position, e.ai.Player
  local best = now and Vector3.Distance(here, now.position) * 0.7 or math.huge               -- a newcomer has to be clearly closer, or enemies ping-pong between two people
  local pick
  local function consider(t) if t and t ~= now then local d = Vector3.Distance(here, t.position) if d < best then best, pick = d, t end end end
  consider(me().transform)
  for _, r in pairs(remotes) do if r:here() and r.health > 0 and alive(r.body) then consider(r.body) end end
  if pick then set_target(e.ai, pick) end
end

local function write_enemy(w, e)
  local at = e.t.position
  local clip, time, speed = e.clips:now()
  local now = Time.unscaledTime
  if clip == e.sent_clip and time >= e.sent_time - 0.05 and (at - e.sent_pos).sqrMagnitude <= 0.0004 and now - e.sent_at < 0.5 then e.sent_time = time return false end
  e.sent_pos, e.sent_clip, e.sent_time, e.sent_at = at, clip, time, now
  local ai = e.ai
  w:u32(e.id):vec3(at):f32(e.t.eulerAngles.y):u8(clip):f32(time):f32(speed):f32(ai.health_max > 0 and ai.health / ai.health_max or 1):bool(ai.Alerted)
  return true
end

local tick_props, tick_bosses

function world.tick()
  if Time.unscaledTime < next_snapshot or not in_scene() then return end
  next_snapshot = Time.unscaledTime + SNAPSHOT
  local friends = company()
  if friends then tick_props() end
  if owner() ~= session.MyId then
    -- Saves differ, so I can have an enemy the owner doesn't. If the owner never mentions it, let it think for itself instead of standing there like a statue.
    for _, e in pairs(enemies) do
      if e.puppet and alive(e.ai) then
        if not e.ai.gameObject.activeInHierarchy then e.since = Time.unscaledTime
        elseif Time.unscaledTime - math.max(e.last_net, e.since) > 4 and is_alive(e) then set_puppet(e, false) end
      end
    end
    return
  end
  if not friends then return end
  tick_bosses()
  local w, n = begin():u8(0), 0
  for _, e in pairs(enemies) do
    if is_alive(e) and e.ai.gameObject.activeInHierarchy then
      retarget(e)
      if write_enemy(w, e) then
        n = n + 1
        if n == 255 or w.Length + ENEMY_BYTES > PACKET then
          w:patch8(4, n)
          say("enemies", nil, w)
          w, n = begin():u8(0), 0
        end
      end
    end
  end
  if n > 0 then w:patch8(4, n) say("enemies", nil, w) end
end

-- ---------------------------------------------------------------- puppets

local function read_enemies(sender, r)
  if r:u32() ~= scene_hash or owner() ~= sender then return end
  for _ = 1, r:u8() do
    local id, at, yaw, clip, time, speed, hp, alerted = r:u32(), r:vec3(), r:f32(), r:u8(), r:f32(), r:f32(), r:f32(), r:bool()
    local e = enemies[id]
    if e and is_alive(e) and e.ai.Player then
      e.last_net = Time.unscaledTime
      if e.ai.gameObject.activeInHierarchy then
        if not e.puppet then set_puppet(e, true) end
        e.net_alerted = alerted
        e.follow:aim(at, yaw)
        e.clips:follow(clip, time, speed)
        -- heals and drift; skipped right after a hit, since the owner may not have it yet
        if e.ai.health_max > 0 and Time.time - e.last_hit > 1.5 and hp > 0 then e.ai.health = hp * e.ai.health_max end
      end
    end
  end
end

function world.move_puppets()
  for _, e in pairs(enemies) do
    if e.puppet and e.follow.Active and is_alive(e) then
      -- knockback spells shove enemies directly; pass the shove on instead of undoing it
      local shove = e.follow:step()
      if shove then local o = owner() if o then say("enemy_push", o, begin():u32(e.id):vec3(shove)) end end
    end
  end
end

-- puppets don't think for themselves
local function unless_puppet(ai) if session.Online and is_puppet(ai) then return false end end
for _, f in ipairs{ "Update", "Run", "Run_Aggro", "TryAttack" } do hook.before("AI_simple", f, unless_puppet) end

hook.before("AI_simple", "FoundPlayer", function(ai)
  local e = session.Online and find(ai)
  if not e or not e.puppet then return end
  local o = owner()
  -- it spotted me: let the owner's real enemy know
  if not replaying and o and not e.net_alerted and Time.time - (e.last_alert or -10) >= 1 then
    e.last_alert = Time.time
    say("enemy_alert", o, begin():u32(e.id))
  end
  return false
end)

-- ---------------------------------------------------------------- what happens here goes out

hook.before("AI_simple", "Hurt", function(ai, call)
  local e, d = find(ai), call.damage
  if replaying or not e or d == 0 or not in_scene() or not is_alive(e) or ai.health_max <= 0 then return end
  e.last_hit = Time.time
  say("enemy_hit", nil, begin():u32(e.id):f32(d / ai.health_max):bool(ai.UNDETH))            -- the game scales enemy health to each player's level, so send a share
end)

function world.id_of_dying(c) local e = is(c, AI_simple) and find(c) return e and e.id or id_of(c) or 0 end

hook.before("AI_simple", "Die", function(ai, call)
  call.data.dying = world.dying
  world.dying = world.id_of_dying(ai)
  local e = find(ai)
  if not e or not is_alive(e) then return end
  use_me(ai)                                                                                 -- Die() pays XP through ai.Player, which could be a friend's body
  if dead[e.id] then return end
  dead[e.id] = true
  if not in_scene() or (replaying and owner() ~= session.MyId) then return end               -- only the owner announces a death caused by someone else's hit
  say("enemy_death", nil, begin():u32(e.id))
end)
hook["finally"]("AI_simple", "Die", function(_, call) world.dying = call.data.dying or 0 end)

--- Enemies the game makes while playing (tower rooms, summons). Both sides make their own copy, so "third Skeleton spawned here" names the same one on each.
hook.after("AI_simple", "Start", function(ai)
  if world.scene == "" or find(ai) then return end
  local name = ai.name:gsub("%(Clone%)", "")
  local n = spawned[name] or 0
  spawned[name] = n + 1
  spawn_total = spawn_total + 1
  add_enemy(hash(hash(scene_hash, "spawned " .. name), "#" .. n), ai)
end)

hook.after("OBJ_HEALTH", "BURN", function(o, call)
  if replaying or not o.MOM or not in_scene() then return end
  local e = find(o.MOM:GetComponent(AI_simple))
  if e then say("enemy_status", nil, begin():u32(e.id):u8(call.which)) end
end)

local BREAKABLE = { [0] = true, [3] = true, [6] = true, [7] = true, [10] = true }

hook.before("OBJ_HEALTH", "Hurt", function(o, call)
  if not session.Online then return end
  if pvp.trigger and casts.ghost_of(pvp.trigger) then return false end                       -- a copy: the caster's game does the damage
  local i = o.gameObject:GetInstanceID()
  local player = pvp.hitboxes[i]
  if player then pvp.strike(player, o, call.damage) return false end
  local ghost = casts.ghost_of(o)
  if ghost then casts.hit_ghost(ghost, call.damage) return false end
  if replaying or not settings.objects or not BREAKABLE[o.type] or not in_scene() then return end
  local id = id_of(o)
  if id then say("object_hit", nil, begin():u32(id):f32(call.damage.x):f32(call.damage.y)) end
end)

-- also covers enemy limbs and armour pieces that break off
hook.before("OBJ_HEALTH", "Die", function(o, call)
  call.data.dying = world.dying
  local id = id_of(o)
  if id then world.dying = id end
  if not id or broken[id] then return end
  broken[id] = true
  if replaying or not settings.objects or not in_scene() then return end
  say("object_broken", nil, begin():u32(id))
end)
hook["finally"]("OBJ_HEALTH", "Die", function(_, call) world.dying = call.data.dying or 0 end)

-- ---------------------------------------------------------------- switches: anything a player sets off that changes the area

local BUTTON, ZONE, BLOOD, WALL, PLATE, LIFT, KEY = 0, 1, 2, 3, 4, 5, 6

-- Switches and trigger zones also start dialog, menus, cutscenes and level exits. Those stay personal: one player walking out must not drag
-- everyone along. Follows the game's delayed "Act_other" chains, since a lever often only starts one.
local PERSONAL = { GOTO_LEVEL, Level_Load_Effect, Dialog, CutScene, Shop_Inventory, Menus, CONTROL, PL_Freeze, ForceSave, SaveTrigger, Teleport_scr, GOTO_PL, Warp_Load, Canvas, Camera, ENDing, POP_on_enable }
local function personal(o, depth)
  depth = depth or 0
  if not o or depth > 4 then return false end
  for _, c in ipairs(PERSONAL) do if o:GetComponentInChildren(c, true) then return true end end
  for _, a in ipairs(components(o, Act_other_scr)) do if a.other and not a.other.transform:IsChildOf(o.transform) and personal(a.other, depth + 1) then return true end end
  return false
end

local function switched(kind, c, target, permanent)
  if replaying or not session.Online and not permanent then return end
  local id = id_of(c)
  if not id or (target and personal(target)) then return end
  if permanent then pulled[id] = kind end
  if not settings.levers or not in_scene() then return end
  say("switch", nil, begin():u8(kind):u32(id))
end

hook.before("Act_Button_scr", "ACT", function(b) if b.near and b.PreAct <= 0 and b.other then switched(BUTTON, b, b.other, true) end end)
hook.before("Act_on_trig", "OnTriggerEnter", function(z, call) if call[1].tag == "Player" and z.ACT and not z.ACT.activeSelf then switched(ZONE, z, z.ACT, true) end end)
hook.before("BloodTrigger", "ACT", function(b) if b.type ~= 3 then switched(BLOOD, b, b.TARG) end end)
hook.before("False_Wall_scr", "ACT", function(w) if not w.open then switched(WALL, w) end end)
hook.before("Pressure_Plate", "Press", function(p) switched(PLATE, p) end)
hook.before("Elevator_Control", "GO", function(e) switched(LIFT, e) end)
hook.before("KeyTrigger", "SUCC", function(k) if k.oth then switched(KEY, k.oth.transform, k.oth.transform:GetChild(0).gameObject, true) end end)
-- the game only expects one passenger: anyone stepping in after the first wouldn't be carried
hook.after("Elevator_Control", "OnTriggerEnter", function(e, call) if session.Online and call[1].gameObject.layer == 10 and e.busy then e.IN = true end end)

local flips = {
  [BUTTON] = function(id)
    pulled[id] = BUTTON
    local b = thing(id, Act_Button_scr)
    if not b or not b.other or personal(b.other) then return end
    b.other:SetActive(true)
    if b.once then Object.Destroy(b.gameObject) end
  end,
  [ZONE] = function(id) pulled[id] = ZONE local z = thing(id, Act_on_trig) if z and z.ACT and not personal(z.ACT) then z.ACT:SetActive(true) end end,
  [BLOOD] = function(id) local b = thing(id, BloodTrigger) if b and b.type ~= 3 and not (b.TARG and personal(b.TARG)) then b:ACT() end end,
  [WALL] = function(id) local w = thing(id, False_Wall_scr) if w then w:ACT() end end,
  [PLATE] = function(id) local p = thing(id, Pressure_Plate) if p and p.isActiveAndEnabled and p.MDL and not p.Pressed then p:Press() end end,
  [LIFT] = function(id)
    local e = thing(id, Elevator_Control)
    if not e or e.busy or not e.isActiveAndEnabled then return end
    local box = e:GetComponent(Collider)
    if box and me() and box.bounds:Contains(me().transform.position) then e.IN = true end    -- ride along if we're standing in it
    e:GO()
  end,
  [KEY] = function(id)
    pulled[id] = KEY
    local g = ids:thing(id)
    if not g or g.transform.childCount == 0 then return end
    g.transform:GetChild(0).gameObject:SetActive(true)
    local box = g:GetComponent(BoxCollider)
    if box then box.enabled = false end
  end,
}

-- ---------------------------------------------------------------- items

function world.item_id(i) return drop_ids[i:GetInstanceID()] or id_of(i) or 0 end
function world.name_item(i, id) drops[id], drop_ids[i:GetInstanceID()] = i, id end

function world.find_item(id, name, at)
  if id ~= 0 then
    if alive(drops[id]) then return drops[id] end
    local placed = thing(id, Item_Pickup_scr)
    if placed then return placed end
  end
  -- dropped by something we couldn't name: the same item lying in the same spot will do
  local best, near = nil, 9
  for _, i in ipairs(game.all("Item_Pickup_scr")) do
    if i.Name == name and world.item_id(i) == 0 then local d = (i.transform.position - at).sqrMagnitude if d < near then best, near = i, d end end
  end
  return best
end

function world.loot_seed(t)
  local source = world.dying ~= 0 and world.dying or id_of(t) or hash(scene_hash, t.name)
  local n = rolls[source] or 0
  rolls[source] = n + 1
  return bit32.bor(hash(bit32.bxor(source, session.Me.Salt), "loot" .. n), 1)
end

-- ---------------------------------------------------------------- nests: only the owner spawns, the rest copy

hook.before("AI_Nest_Spawner", "Spawn", function(nest, call)
  if not session.Online then return end
  call.data.before = nest.ActiveNPCs[call.SP] or false
  local o = owner()
  if o and o ~= session.MyId then return false end
end)

local function put_nested(w, id) local n = nested[id] return w:u32(id):u32(n.nest):u8(n.slot):u8(n.kind) end

hook.after("AI_Nest_Spawner", "Spawn", function(nest, call)
  if not session.Online or not call.ran then return end
  local slot = call.SP
  local made, nest_id = nest.ActiveNPCs[slot], id_of(nest)
  if not made or made == call.data.before or not nest_id then return end
  local kind = 0
  for i, p in each(nest.NPCS) do if p and p.name == made.name then kind = i break end end
  spawn_total = spawn_total + 1
  local id = hash(nest_id, "spawn " .. session.MyId .. "#" .. spawn_total .. "." .. Time.frameCount)
  if not add_enemy(id, made:GetComponent(AI_simple)) then return end
  nested[id] = { nest = nest_id, slot = slot, kind = kind }
  if in_scene() then say("nest_spawn", nil, put_nested(begin(), id)) end
end)

local function read_nested(r)
  local id, n = r:u32(), { nest = r:u32(), slot = r:u8(), kind = r:u8() }
  local nest = thing(n.nest, AI_Nest_Spawner)
  if not nest or enemies[id] or n.slot >= nest.SpawnPoints.Length or n.slot >= nest.ActiveNPCs.Length or n.kind >= nest.NPCS.Length then return end
  local before = nest.ActiveNPCs[n.slot]
  if before then Object.Destroy(before) end
  local prefab = nest.NPCS[n.kind]
  local made = Object.Instantiate(prefab, nest.SpawnPoints[n.slot].position, Quaternion.identity, nest.transform)
  made.name = prefab.name
  nest.ActiveNPCs[n.slot] = made
  local ai = made:GetComponent(AI_simple)
  ai.BAR = nest.BAR
  local e = add_enemy(id, ai)
  nested[id] = n
  if e and me() then ai.Player = me().transform set_puppet(e, owner() ~= session.MyId) end
end

-- ---------------------------------------------------------------- boss phases and loose props

tick_bosses = function()
  for _, b in ipairs(bosses) do
    if alive(b.component) and b.component.isActiveAndEnabled then
      local p = b.component.Phase
      if phases[b.id] ~= p then phases[b.id] = p say("boss_phase", nil, begin():u32(b.id):u8(p)) end
    end
  end
end

local function put_prop(w, p) local t = p.body.transform return w:u32(p.id):vec3(t.position):vec3(t.eulerAngles):vec3(p.body.velocity) end

-- whoever stands closest pushes them for everybody
tick_props = function()
  if not settings.objects or not me() or #props == 0 then return end
  local here = me().transform.position
  local w, n, packets = nil, 0, 0
  for _, p in ipairs(props) do
    if alive(p.body) and Time.unscaledTime >= p.till and (p.moving or not p.body:IsSleeping()) then
      local t = p.body.transform
      local at = t.position
      if (at - p.at).sqrMagnitude <= 0.0016 and Quaternion.Angle(t.rotation, p.rot) <= 3 then p.moving = false
      else
        local d, closer = (at - here).sqrMagnitude, false
        for _, r in pairs(remotes) do if r:here() and (at - r.pos).sqrMagnitude < d then closer = true break end end
        if not closer then
          p.moving, p.moved, p.at, p.rot = true, true, at, t.rotation
          w = w or begin():u8(0)
          put_prop(w, p)
          n = n + 1
          if w.Length + 44 > PACKET then
            say("props", nil, w:patch8(4, n))
            w, n, packets = nil, 0, packets + 1
            if packets >= 4 then return end
          end
        end
      end
    end
  end
  if n > 0 then say("props", nil, w:patch8(4, n)) end
end

local function read_props(r, n)
  for _ = 1, n do
    local id, at, rot, speed = r:u32(), r:vec3(), Quaternion.Euler(r:vec3()), r:vec3()
    local p = prop_by_id[id]
    if p and alive(p.body) and not p.body.isKinematic then
      p.till, p.at, p.rot, p.moved, p.moving = Time.unscaledTime + 0.4, at, rot, true, false
      p.body.transform:SetPositionAndRotation(at, rot)
      p.body.velocity = Vector3.ClampMagnitude(speed, 40)
    end
  end
end

-- ---------------------------------------------------------------- what others say

local heard = {}

function heard.enemy_hit(_, r, from)
  local e, share, undying = enemies[r:u32()], r:f32(), r:bool()
  if not e or not is_alive(e) or e.ai.health_max <= 0 or not e.ai.Animate then return end
  e.last_hit = Time.time
  local body = from and alive(from.body) and from.body
  if not e.puppet and not e.ai.Alerted and body then set_target(e.ai, body) end
  if not undying then e.ai.UNDETH = false end                                                -- some weapons switch off resurrection
  e.ai:Hurt(clamp(share, -1, 1) * e.ai.health_max)
  if share > 0 and from and alive(e.t) then pvp.effect("IMPACTS/IMPACT_FLESH", e.t.position + Vector3.up) end
end

function heard.enemy_death(_, r)
  local id = r:u32()
  local e = enemies[id]
  if not e or not is_alive(e) then return end
  if not e.ai.gameObject.activeInHierarchy or not e.ai.Animate then dead[id] = true Object.Destroy(e.ai.gameObject) return end
  e.ai.health = 0
  e.ai:StopAllCoroutines()
  e.ai:Die()                                                                                 -- the game's own death: everybody gets XP and their own loot roll
end

function heard.enemy_alert(_, r, from)
  local e = enemies[r:u32()]
  if not e or e.puppet or not is_alive(e) or e.ai.Alerted or not e.ai.Animate or not e.ai.isActiveAndEnabled then return end
  if from and alive(from.body) then set_target(e.ai, from.body) end
  e.ai:FoundPlayer()
end

function heard.enemy_push(_, r)
  local e, by = enemies[r:u32()], Vector3.ClampMagnitude(r:vec3(), 12)
  if not e or e.puppet or not is_alive(e) then return end
  if e.agent and e.agent.isOnNavMesh then e.agent:Move(by) else e.t.position = e.t.position + by end
end

function heard.enemy_status(_, r)
  local e, which = enemies[r:u32()], r:u8()
  if not e or not is_alive(e) or which > 2 then return end
  -- the attacker's own copy deals the burn and poison ticks; here it's only for show
  pvp.effect(which == 0 and "EFFECTS/FIRE_SMALL" or which == 1 and "EFFECTS/ICE" or "EFFECTS/POISON", e.t.position, which == 1 and 15 or 8, e.t, e.t.rotation)
  if which == 0 then e.ai:UnFreeze() elseif which == 1 and e.ai.isActiveAndEnabled then e.ai:Freeze() end
end

function heard.nest_spawn(sender, r) if owner() == sender then read_nested(r) end end

function heard.object_hit(_, r)
  local id, amount, element = r:u32(), r:f32(), r:f32()
  if not settings.objects or broken[id] then return end
  local o, i = thing(id, OBJ_HEALTH), round(element)
  if o and BREAKABLE[o.type] and o.gameObject.activeInHierarchy and o.Damage_Mult and i >= 0 and i < o.Damage_Mult.Length then o:Hurt(Vector2(amount, element)) end
end

function heard.object_broken(_, r)
  local id = r:u32()
  if not settings.objects or broken[id] then return end
  local o = thing(id, OBJ_HEALTH)
  if not o or not o.gameObject.activeInHierarchy or (o.type == 2 and not o.MOM) then broken[id] = true return end
  o:Die()
end

function heard.props(_, r) if settings.objects then read_props(r, r:u8()) end end
heard["switch"] = function(_, r) local k, id = r:u8(), r:u32() if settings.levers and flips[k] then flips[k](id) end end

function heard.boss_phase(sender, r)
  local b, phase = thing(r:u32(), Boss), r:u8()
  if owner() == sender and b and b.isActiveAndEnabled and phase < b.Stages.Length and b.Phase ~= phase then b:Skip(phase) end
end

function heard.state_dump(sender, r)
  if owner() ~= sender then return end
  -- things that happened before we arrived disappear quietly: no free XP or loot
  for _ = 1, r:u16() do
    local id = r:u32()
    if not dead[id] then dead[id] = true if enemies[id] and alive(enemies[id].ai) then enemies[id].ai.gameObject:SetActive(false) end end
  end
  for _ = 1, r:u16() do
    local id = r:u32()
    if settings.objects and not broken[id] then broken[id] = true local o = thing(id, OBJ_HEALTH) if o then o.gameObject:SetActive(false) end end
  end
  local later = {}
  for _ = 1, r:u16() do later[#later + 1] = { r:u32(), r:u8() } end
  for _ = 1, r:u16() do read_nested(r) end
  read_props(r, r:u16())
  if settings.levers then for _, x in ipairs(later) do if not pulled[x[1]] and flips[x[2]] then flips[x[2]](x[1]) end end end
end

local function send_dump(to)
  if owner() ~= session.MyId then return end
  local w = begin()
  for _, set in ipairs{ dead, broken } do w:u16(count(set)) for id in pairs(set) do w:u32(id) end end
  w:u16(count(pulled)) for id, kind in pairs(pulled) do w:u32(id):u8(kind) end
  local living = filter(keys(nested), function(id) return enemies[id] and is_alive(enemies[id]) end)
  w:u16(#living) for _, id in ipairs(living) do put_nested(w, id) end
  local moved = filter(props, function(p) return p.moved and alive(p.body) end)
  w:u16(math.min(#moved, 500)) for i = 1, math.min(#moved, 500) do put_prop(w, moved[i]) end
  session:Send("state_dump", w, to)
end

function world.receive(kind, sender, r, from)
  if not in_scene() then return end
  if kind == "enemies" then read_enemies(sender, r) return end
  if kind == "state_request" then send_dump(sender) return end
  if r:u32() ~= scene_hash or not heard[kind] then return end
  replaying = true
  local ok, e = pcall(heard[kind], sender, r, from)
  replaying = false
  if not ok then error(e, 0) end
end

--- For tests.
function world.numbers() local p, a = 0, 0 for _, e in pairs(enemies) do if e.puppet then p = p + 1 end if is_alive(e) then a = a + 1 end end return { enemies = count(enemies), alive = a, puppets = p, dead = count(dead), broken = count(broken), pulled = count(pulled), owner = owner(), props = #props } end
world.enemies = function() return enemies end

return world
