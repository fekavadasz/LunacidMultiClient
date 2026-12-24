--[[ What's in your hands, for the scripts that bring their own weapons or move the game's. They say how it should sit and
     move, this file does it, after the game's own animation and once a frame.

     claims    a weapon a script plays itself: the game neither swings nor blocks with it, the script hears the buttons
     pose      where a claimed weapon's fist sits, seen from the eyes
     turn      any weapon, moved on top of what the game does with it
     part      a piece of the model: a magazine, a slide, the other half of a butterfly knife
     arm       the left hand on its own: on the weapon, or anywhere in front of the eyes, and on the way between two places
     right     the right hand lets go of the weapon for a moment: a bolt
     open      how open the hands are ]]
local hold = { zoom = 1 }
local claims = {}                                  -- weapon -> { who, fire, second }
local now = nil                                    -- { weapon, root, rest, grip, left, parts, pose, turn }
local euler = Quaternion.Euler
local BACK = nil                                   -- undoes the way the fist is mounted

local function bare(w) return game.bare((w.name:gsub("%(Clone%)", ""))) end

--- names: a list. fire(down) and second(down) are the two mouse buttons.
function hold.claim(who, names, fire, second)
  for _, n in ipairs(names) do claims[n:upper()] = { who = who, fire = fire, second = second } end
end
function hold.claimed() local c = con() local w = c and c.EQ_WEP return w ~= nil and claims[bare(w)] or nil end

--- Does a script say where the weapon in the hand sits?
function hold.poses() return now ~= nil and now.pose ~= nil and now.grip ~= nil and hold.claimed() ~= nil end

--- The weapon in the hand right now, looked at once per copy.
local function current()
  local c = con()
  local w = c and c.EQ_WEP
  if not w or not alive(w) then now = nil return nil end
  local id = w:GetInstanceID()
  if now and now.id == id then return now end
  local t = w.transform
  now = { id = id, weapon = w, name = bare(w), root = t, rest = t.localRotation, at = t.localPosition, grip = t:Find("GRIP"), parts = {} }
  now.left = now.grip and now.grip:Find("LEFT_HAND") or nil
  now.open = { 0, 0 }
  for _, x in ipairs(components(w, Transform)) do if x.name:sub(1, 4) == "HAND" and x.parent == t then now.right = { t = x, at = x.localPosition, turn = x.localRotation } break end end
  for _, x in ipairs(components(w, Transform)) do
    if not now.parts[x.name] then now.parts[x.name] = { t = x, at = x.localPosition, turn = x.localRotation } end
  end
  if now.grip then
    -- game light alone leaves dark metal black in a cave
    local l = GameObject("light"):AddComponent(Light)
    l.transform:SetParent(now.grip, false) l.transform.localPosition = vec(-0.25, 0.35, -0.2)
    l.range, l.intensity, l.cullingMask, l.color = 2.2, 0.75, bit32.lshift(1, w.gameObject.layer), "#FFF1E0"
  end
  return now
end

function hold.pose(pos, rot) local n = current() if n then n.pose = { pos, rot } end end
function hold.turn(pos, rot) local n = current() if n then n.turn = pos and { pos, rot } or nil end end
function hold.part(name, pos, rot)
  local n = current()
  local p = n and n.parts[name]
  if not p or not alive(p.t) then return false end
  p.t.localPosition = pos and p.at + pos or p.at
  p.t.localRotation = rot and p.turn * euler(rot) or p.turn
  return true
end
--- The left hand's own move, on top of where it sits. nil: gone.
function hold.left(pos, rot)
  local n = current()
  if not n or not n.left or not alive(n.left) then return end
  if n.left.gameObject.activeSelf ~= (pos ~= nil) then n.left.gameObject:SetActive(pos ~= nil) end
  if pos then hold.part("LEFT_HAND", pos, rot) end
end
--- Where the left hand is between two places: { "gun" or "eye", place, degrees }. On the gun it's counted from where it holds it.
function hold.arm(a, b, k)
  local n = current()
  if not n or not n.left or not alive(n.left) then return end
  n.arm = a and { a, b or a, k or 0 } or nil
  if not a then hold.part("LEFT_HAND") end
  if not n.left.gameObject.activeSelf then n.left.gameObject:SetActive(true) end
end
--- The right hand, seen from where it holds the weapon.
function hold.right(pos, rot) local n = current() if n and n.right then n.off = pos and { pos, euler(rot or vec()) } or nil end end
function hold.open(right, left) local n = current() if n then n.open = { right or 0, left or 0 } end end

--- Where the index finger goes: the trigger, seen from the fist. nil: around the grip with the others.
function hold.trigger(at) local n = current() if n then n.trigger = at end end
--- In the world, right now.
function hold.trigger_at() local n = now if n and n.trigger and n.grip and alive(n.grip) and not n.off then return n.grip.position + n.grip.rotation * n.trigger end end

--- A streak behind a point of the weapon, while it's on.
function hold.trail(on, name, color, width)
  local n = current()
  local p = n and n.parts[name or "TIP"]
  if not p or not alive(p.t) then return end
  n.trails = n.trails or {}
  local t = n.trails[name or "TIP"]
  if not t then
    if not on then return end
    t = p.t.gameObject:AddComponent(TrailRenderer)
    n.trails[name or "TIP"] = t
    t.material = Material(Shader.Find("Legacy Shaders/Particles/Additive"))
    t.time, t.minVertexDistance, t.startWidth, t.endWidth, t.numCapVertices = 0.13, 0.004, width or 0.05, 0, 2
    t.startColor = color or "#A9C4FF"
    local c = t.startColor
    t.startColor, t.endColor = Color(c.r, c.g, c.b, 0.5), Color(c.r, c.g, c.b, 0)
  end
  if t.emitting ~= on then t.emitting = on if on then t:Clear() end end
end

--- For who dresses the hands: what they hold, whether it's shown, and how open they are.
function hold.now() local n = now if n and alive(n.weapon) then return n.weapon, not n.hidden, n.open[1], n.open[2], n.id end end

function hold.show(on)
  local n = current()
  if not n or n.hidden == not on then return end
  n.hidden = not on
  if not n.drawn then n.drawn = {} for i, r in ipairs(components(n.weapon, Renderer)) do n.drawn[i] = { r, r.enabled } end end
  for _, d in ipairs(n.drawn) do if alive(d[1]) then d[1].enabled = on and d[2] end end
end
--- Where a point of the model is in the world.
function hold.point(name) local n = current() local p = n and n.parts[name] if not (p and alive(p.t)) then return nil end local b = mods.get("lunacid.basics") local c = b and b.camera return c and c.through and c.through(p.t.position) or p.t.position end

-- The look at a weapon belongs to the client. For weapons a script poses, it asks here and the move goes on top of the pose.
local function looks_at() local b = mods.get("lunacid.basics") return b and b.inspect end
events.on("update", function()
  local b = mods.get("lunacid.basics")
  local i, cam = b and b.inspect, b and b.camera
  if i and i.taken ~= hold.poses then i.taken = hold.poses end
  if cam then cam.custom = hold.poses() cam.eyes, cam.zoom = now ~= nil and now.hidden == true and alive(now.weapon), hold.zoom end          -- a scope is for the eyes
end)

-- One of the places hold.arm knows, in the world.
local function place_of(n, eye, spec)
  local rot = spec[3] or vec()
  if spec[1] == "eye" then return eye:TransformPoint(spec[2] + vec(0, 0, n.reach or 0)), eye.rotation * euler(rot) end
  local p = n.parts.LEFT_HAND
  return n.grip.position + n.grip.rotation * (p.at + spec[2]), n.grip.rotation * p.turn * euler(rot)
end
local function hands_too(n, eye)
  local r = n.right
  if r and alive(r.t) then
    if n.off then
      r.t.localPosition, r.t.localRotation = r.at, r.turn
      local g = n.grip
      local q = g.rotation * n.off[2] * Quaternion.Inverse(g.rotation)
      r.t.position = g.position + g.rotation * n.off[1] + q * (r.t.position - g.position)
      r.t.rotation = q * r.t.rotation
      n.was_off = true
    elseif n.was_off then n.was_off = nil r.t.localPosition, r.t.localRotation = r.at, r.turn end
  end
  if n.arm and alive(n.left) then
    local p, q = place_of(n, eye, n.arm[1])
    if n.arm[3] > 0 then
      local p2, q2 = place_of(n, eye, n.arm[2])
      p, q = Vector3.Lerp(p, p2, n.arm[3]), Quaternion.Slerp(q, q2, n.arm[3])
    end
    n.left.position, n.left.rotation = p, q
  end
  -- a chain from the end of one weapon to the end of the other, hanging a bit
  local links = n.links
  if links == nil then
    links = {}
    for i = 1, 40 do local l = n.grip:Find("LINK_" .. i) if not l then break end links[i] = l end
    n.links = links
  end
  if #links > 0 then
    local a, b = n.parts.END, n.parts.END_LEFT
    if a and b and alive(a.t) and alive(b.t) then
      local p, q = a.t.position, b.t.position
      local gap = Vector3.Distance(p, q)
      local long = #links * 0.026
      local sag = math.sqrt(math.max(0, long * long - gap * gap)) * 0.42
      local down, before = eye.up * -sag, p
      for i, l in ipairs(links) do
        local k = i / (#links + 1)
        local at = Vector3.Lerp(p, q, k) + down * (4 * k * (1 - k))
        l.position = at
        if (at - before).sqrMagnitude > 1e-8 then l.rotation = Quaternion.LookRotation(at - before, eye.up) * euler(0, 0, i % 2 * 90) end
        before = at
      end
    end
  end
end

local zoomed = false
events.on("lateUpdate", function()
  local p = me()
  local cam = p and p.CAM1
  if not cam then now = nil return end
  -- two cameras look at the world, and in some places both draw what's in your hands
  if hold.zoom ~= 1 or zoomed then
    zoomed = hold.zoom ~= 1
    local fov = con().CURRENT_SYS_DATA.FOV
    if zoomed then fov = math.deg(2 * math.atan(math.tan(math.rad(fov) / 2) / hold.zoom)) end
    cam.fieldOfView = fov
    if p.CAM2 then p.CAM2.fieldOfView = fov end
  end
  local n = current()
  if not n or not alive(n.root) then return end
  local eye = cam.transform
  if n.pose and n.grip and claims[n.name] then
    BACK = BACK or euler(0, 90, 0)
    local hands = p.HANDS.transform                                          -- somebody who plays left-handed has them mirrored, which these weapons can't be
    if hands.localScale.x < 0 then hands.localScale = Vector3.one * 0.5 end
    local at, turn = n.pose[1], n.pose[2]
    local i = looks_at()
    if i then
      local more, by, pieces = i.now()
      if more and pieces then at, turn = at + more, turn + by for name, x in pairs(pieces) do hold.part(name, nil, vec(x, 0, 0)) end end
    end
    local b = mods.get("lunacid.basics")
    at = vec(at.x, at.y, at.z + (b and b.camera and b.camera.reach or 0))
    n.reach = b and b.camera and b.camera.reach or 0
    local q = eye.rotation * euler(turn) * BACK
    n.root.rotation = q
    n.root.position = eye:TransformPoint(at) + q * (vec(0, 0.13, 0) * n.root.lossyScale.y)
    hands_too(n, eye)
  elseif n.turn or n.turned then
    n.root.localPosition, n.root.localRotation = n.at, n.rest
    n.turned = n.turn ~= nil
    if n.turn then
      local fist = n.parts.Character1_RightHand
      local pivot = fist and fist.t.position or n.root.position
      local q = eye.rotation * euler(n.turn[2]) * Quaternion.Inverse(eye.rotation)
      n.root.position = pivot + q * (n.root.position - pivot) + eye:TransformVector(n.turn[1])
      n.root.rotation = q * n.root.rotation
    end
  end
end)

-- ---------------------------------------------------------------- the buttons

local down = { fire = false, second = false }
local function button(which)
  return function(c, call)
    local mine = c.EQ_WEP and claims[bare(c.EQ_WEP)]
    if not mine then down[which] = false return end
    local ok, v = pcall(generic, call.value, "Get", "Single")
    v = ok and (v or 0) > 0.4 and c.Current_Gameplay_State == 0
    if v ~= down[which] then down[which] = v if mine[which] then mine[which](v) end end
    return false
  end
end
hook.before("CONTROL", "OnFire", button("fire"), -900)
hook.before("CONTROL", "OnBlock", button("second"), -900)
hook.after("Player_Control_scr", "OnLook", function(p) if hold.zoom ~= 1 and p == me() then p.New_rotation = p.New_rotation * (1 / core.steer().Zoom) end end)      -- the player's own scoped in sensitivity, look.lua

--- Turns the view: up and right are positive.
function hold.kick(up, right) local p = me() if p then local r = p.ROT p.ROT = vec(clamp(r.x - up, -90, 90), r.y + right, r.z) end end

--- A script is gone, and everything it held with it.
function hold.release(who)
  local any = false
  for _, n in ipairs(keys(claims)) do if claims[n].who == who then claims[n] = nil any = true end end
  if hold.owner == who then hold.zoom, hold.owner = 1, nil hold.show(true) if now then now.pose, now.turn, now.arm, now.off, now.trigger, now.open = nil, nil, nil, nil, nil, { 0, 0 } now.turned = true for _, t in pairs(now.trails or {}) do if alive(t) then t.emitting = false end end end end
  return any
end

return hold
