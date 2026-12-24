--[[ Spells, arrows, thrown items and summons. Everybody runs the real prefab, so walls rise, projectiles fly and
     explosions go off everywhere. Copies ("ghosts") lose every script that touches the local player, and their damage
     is left to the caster's own game. The caster then reports where solid pieces and summons are, and when they break. ]]
local casts = {}
local MAX = 250

-- Scripts that only touch their own object, so a copy may run them.
local SAFE = {}
for n in ([[Item_Emit Break_from_parent Auto_Kill Act_other_scr Damage_Trigger OBJ_HEALTH Kill_Other Rotate_Constant Place_on_Ground FIX_Rot SetROT FULL_bill_scr Bill_scr
  VertBill_Once HalfBill Random_Snd_scr Random_Snd_Delay Audio_fade_in Lerp_effect Light_Fade Anim_Speed AfterForce SpriteAnimate Material_A_fade_scr Material_Effect RAND_scale
  Scale_Holder_Scr rope]]):gmatch("%S+") do SAFE[n] = true end

local mine, ghosts, parts, next_id = {}, {}, {}, 0
local function key(owner, id) return owner * 65536 + id end

--- { owner, cast, node } if this belongs to a friend's spell.
function casts.ghost_of(c) return c and parts[c.gameObject:GetInstanceID()] end

local function index(root)
  local l = { nodes = {}, track = {}, gone = {}, sent = {}, sent_yaw = {}, clips = {}, clip = {}, follow = {}, anim = {}, born = Time.time }
  for i, t in ipairs(components(root, Transform)) do
    if i > MAX then break end
    l.nodes[i], l.clip[i] = t, 255
    local summon = t:GetComponent(AI_companion) ~= nil
    l.track[i] = i == 1 or summon or (t:GetComponent(OBJ_HEALTH) ~= nil and t:GetComponentInParent(AI_companion) == nil)
    if summon then
      l.anim[i] = t:GetComponentInChildren(Animation, true)
      if l.anim[i] then l.clips[i] = Clips(l.anim[i]) end
    end
  end
  return l
end

-- ---------------------------------------------------------------- casting

local function announce(l, late, to)
  local root = l.nodes[1]
  local there = alive(root)
  local w = packet():u16(l.id):str(l.path):f32(late and math.max(0.5, l.life - (Time.time - l.born)) or l.life)
    :vec3(there and root.position or Vector3.zero):vec3(there and root.eulerAngles or Vector3.zero):bool(late)
  if late then
    w:u8(#l.nodes)
    for _, t in ipairs(l.nodes) do w:u8(not alive(t) and 0 or t.gameObject.activeSelf and 2 or 1) end
  end
  session:Send("cast", w, to)
end

--- Something I made appears in the world: made is the object, path where it came from.
function casts.mine(path, made, life)
  if not session.Online or not alive(made) or casts.ghost_of(made.transform) or not path or path:upper():sub(1, 6) ~= "MAGIC/" then return end
  local l = index(made)
  l.id, l.path, l.life = next_id, path, life
  next_id = (next_id + 1) % 65536
  mine[#mine + 1] = l
  announce(l, false, EVERYONE)
end

--- Somebody walked in: show them the walls and summons that are still standing.
function casts.show_to(player)
  for _, l in ipairs(mine) do
    local standing = false
    for i, t in ipairs(l.nodes) do if l.track[i] and alive(t) and (i > 1 or l.life > 8) then standing = true l.sent[i] = nil end end
    if standing then announce(l, true, player) end
  end
end

local function remove(k)
  for _, t in ipairs(ghosts[k].nodes) do if alive(t) then parts[t.gameObject:GetInstanceID()] = nil Object.Destroy(t.gameObject) end end
  ghosts[k] = nil
end

function casts.clear() mine = {} for _, k in ipairs(keys(ghosts)) do remove(k) end parts = {} end
function casts.forget_player(id) for _, k in ipairs(keys(ghosts)) do if ghosts[k].owner == id then remove(k) end end end

--- The caster's reports.
function casts.tick()
  for m = #mine, 1, -1 do
    local l, any = mine[m], false
    local due = Time.time >= (l.next_pose or 0)
    if due then l.next_pose = Time.time + 0.08 end
    for i, t in ipairs(l.nodes) do
      if l.track[i] and not l.gone[i] then
        if not alive(t) then
          l.gone[i] = true
          session:Send("cast_gone", packet():u16(l.id):u8(i))
        else
          any = true
          local skip = not due or not t.gameObject.activeInHierarchy
          if not skip and i == 1 then
            -- fast projectiles fly on their own on every screen; correcting them only makes them stutter
            local b = t:GetComponent(Rigidbody)
            skip = b ~= nil and not b.isKinematic and b.velocity.sqrMagnitude > 64
          end
          if not skip then
            local clip = l.clips[i] and l.clips[i]:now() or 255
            local at, rot = t.position, t.eulerAngles
            if not l.sent[i] or (at - l.sent[i]).sqrMagnitude >= 0.0025 or math.abs(Mathf.DeltaAngle(rot.y, l.sent_yaw[i])) >= 4 or clip ~= l.clip[i] then
              l.sent[i], l.sent_yaw[i], l.clip[i] = at, rot.y, clip
              session:Send("cast_pose", packet():u16(l.id):u8(i):vec3(at):vec3(rot):u8(clip))
            end
          end
        end
      end
    end
    if not any then table.remove(mine, m) end
  end
  for _, k in ipairs(keys(ghosts)) do
    local g, left = ghosts[k], false
    if Time.time - g.born < 600 then for _, t in ipairs(g.nodes) do if alive(t) then left = true break end end end
    if not left then remove(k) end
  end
end

--- Slides ghosts to where the caster says they are.
function casts.move_ghosts()
  local k = 1 - math.exp(-14 * Time.deltaTime)
  for _, g in pairs(ghosts) do
    for i, f in pairs(g.follow) do
      local t = g.nodes[i]
      if alive(t) then
        local far = (t.position - f.at).sqrMagnitude > 16
        t.position = far and f.at or Vector3.Lerp(t.position, f.at, k)
        t.rotation = Quaternion.Slerp(t.rotation, f.rot, far and 1 or k)
      end
    end
  end
end

-- ---------------------------------------------------------------- receiving

function casts.read_cast(owner, r)
  local id, path, life, at, rot, late = r:u16(), r:str(80), clamp(r:f32(), 0.05, 600), r:vec3(), Quaternion.Euler(r:vec3()), r:bool()
  if path:upper():sub(1, 6) ~= "MAGIC/" or ghosts[key(owner, id)] then return end
  local prefab = Resources.Load(path)
  if not prefab then return end
  local go = Object.Instantiate(prefab, at, rot, pvp.shelf())         -- under an inactive parent nothing wakes up until we're done with it
  local l = index(go)
  l.owner, l.id = owner, id
  for i, t in ipairs(l.nodes) do
    local g = t.gameObject
    if i == 1 or g:GetComponent(MAX_CHECK) then g.name = "LT " .. g.name end          -- spell limits count objects by name; a friend's wall must not use up yours
    if i == 1 or g:GetComponent(Damage_Trigger) or g:GetComponent(OBJ_HEALTH) then parts[g:GetInstanceID()] = { owner = owner, cast = id, node = i } end
  end
  -- removed, not disabled: Unity still sends trigger events to disabled scripts
  for _, m in ipairs(components(go, MonoBehaviour)) do if alive(m) and not SAFE[typeof(m)] then Object.DestroyImmediate(m) end end
  for _, a in ipairs(components(go, NavMeshAgent)) do Object.DestroyImmediate(a) end
  for i in pairs(l.anim) do
    -- summons are moved, and ended, by their owner
    for _, b in ipairs(components(l.nodes[i], Rigidbody)) do b.isKinematic = true end
    for _, a in ipairs(components(l.nodes[i], Auto_Kill)) do Object.DestroyImmediate(a) end
  end
  local kill = go:GetComponent(Auto_Kill)
  if kill then kill.delay = life end
  if late then
    for _, e in ipairs(components(go, Item_Emit)) do e.enabled = false end             -- already thrown
    for i = 1, r:u8() do
      local s, t = r:u8(), l.nodes[i]
      if t and i > 1 then if s == 0 then Object.Destroy(t.gameObject) else t.gameObject:SetActive(s == 2) end end
    end
  end
  ghosts[key(owner, id)] = l
  go.transform:SetParent(nil, true)
end

local function node(owner, id, i) local l = ghosts[key(owner, id)] if l and alive(l.nodes[i]) then return l, l.nodes[i] end end

function casts.read_pose(owner, r)
  local id, i, at, rot, clip = r:u16(), r:u8(), r:vec3(), Quaternion.Euler(r:vec3()), r:u8()
  local l, t = node(owner, id, i)
  if not l then return end
  if not l.follow[i] then
    local b = t:GetComponent(Rigidbody)
    if b and (i > 1 or b.velocity.sqrMagnitude < 64) then b.velocity = Vector3.zero b.isKinematic = true end
    if i > 1 then t.position = at t.rotation = rot end
  end
  l.follow[i] = { at = at, rot = rot }
  if not t.gameObject.activeSelf then t.gameObject:SetActive(true) end                  -- e.g. the wall behind the red box
  if clip ~= 255 and l.clips[i] and clip ~= l.clip[i] then l.clips[i]:follow(clip, 0, 1) end
  l.clip[i] = clip
end

function casts.read_gone(owner, r)
  local id, i = r:u16(), r:u8()
  local l, t = node(owner, id, i)
  if not l then return end
  local solid = t:GetComponent(OBJ_HEALTH)
  if solid and t.gameObject.activeInHierarchy then solid:Die() return end                -- crumbles like the original
  if i == 1 then Object.Destroy(t.gameObject, 0.5) else Object.Destroy(t.gameObject) end -- the spell usually ends on its own; give its last effects a moment
end

--- I hit a friend's wall or coffin: their game decides when it breaks.
function casts.hit_ghost(part, damage) session:Send("cast_hit", packet():u16(part.cast):u8(part.node):f32(damage.x):f32(damage.y), part.owner) end

function casts.read_hit(r)
  local id, i, x, y = r:u16(), r:u8(), r:f32(), r:f32()
  for _, l in ipairs(mine) do
    if l.id == id and alive(l.nodes[i]) then
      local o, e = l.nodes[i]:GetComponent(OBJ_HEALTH), round(y)
      if o and o.Damage_Mult and e >= 0 and e < o.Damage_Mult.Length then o:Hurt(Vector2(x, y)) end
      return
    end
  end
end

-- ---------------------------------------------------------------- noticing what I cast

hook.before("Magic_scr", "Cast", function(m, call) if session.Online then call.data.before = m.MAG or false end end)
hook.after("Magic_scr", "Cast", function(m, call)
  if not session.Online then return end
  local made = m.MAG
  if made and made ~= call.data.before then casts.mine("MAGIC/CAST/" .. m.MAG_CHILD, made, m.MAG_LIFE) end          -- otherwise it fizzled
end)

-- arrows, bolts and weapon beams
hook.after("Spawn_on_enable", "OnEnable", function(s)
  if not session.Online or s.NPC_MAGIC or not s.MAG or (s.item or "") == "" or (not s.WEPPY and not s.FromCam) then return end
  local kill = s.MAG:GetComponent(Auto_Kill)
  casts.mine(s.item, s.MAG, kill and kill.delay or 10)
end)

hook.before("Useable_Item", "Use", function(i, call) call.data.count = i.Count end)
hook.after("Useable_Item", "Use", function(i, call)
  local what = i.ITM_CAST
  if not session.Online or i.Count >= (call.data.count or 0) or not what or what == "" or what == "0" then return end  -- the count drops only if the item really went off
  -- the game doesn't keep hold of what it threw, so look for the newest match
  local name, thrown = what:match("[^/]*$"):lower() .. "(clone)", nil
  for _, g in each(SceneManager.GetActiveScene():GetRootGameObjects()) do if g.name:lower() == name then thrown = g end end
  if not thrown then return end
  local kill = thrown:GetComponent(Auto_Kill)
  casts.mine(what, thrown, kill and kill.delay or 60)
end)

return casts
