--[[ /noclip: flying through everything like in CS2. Only the server can switch it on. You go where you look, Space goes up, the
     crouch key down, and the sprint key is the fast one. Nothing touches you and falling starts again from where you stop. ]]
local noclip = { on = false }
local SPEED, FAST, PULL = 13, 3, 7                -- metres a second, how much the sprint key adds, how quickly you're up to it
local speed = Vector3.zero

local function wall(p, there) if p.BODY.detectCollisions ~= there then p.BODY.detectCollisions = there end end
local function soft(p) local f = p:GetComponent(Player_Feet) if f then f.fall_dist = p.transform.position.y end end
local after_ = 0
function noclip.set(on)
  local p = me()
  if on == noclip.on then return end
  noclip.on, speed = on, p and p.BODY.velocity or Vector3.zero
  if not on and p then wall(p, true) p.BODY.velocity = Vector3.ClampMagnitude(p.BODY.velocity, 6) soft(p) after_ = Time.time + 0.3 end
end

local function key(k) return not ui.typing() and keyheld(k) == true end
local function crouch() local b = mods.get("lunacid.basics") return not ui.typing() and b ~= nil and b.crouch_held() == true end
hook.before("Player_Control_scr", "PLMOVE", function(p) if noclip.on and p == me() then return false end end, -3000)
hook.finally("Player_Control_scr", "PLMOVE", function(p)
  if p ~= me() or not p.BODY then return end
  if not noclip.on then if Time.time < after_ then soft(p) end return end
  wall(p, false)
  local look = Quaternion.Euler(p.ROT.x, p.ROT.y, 0)
  local free = con().Current_Gameplay_State == 0 and not p.Freeze
  local want = Vector3.zero
  if free then
    want = look * vec(p.horizontal, 0, p.vertical) + Vector3.up * ((key("Space") and 1 or 0) - (crouch() and 1 or 0))
    want = Vector3.ClampMagnitude(want, 1) * (SPEED * (key("LeftShift") and FAST or 1))
  end
  speed = Vector3.Lerp(speed, want, 1 - math.exp(-PULL * Time.fixedDeltaTime))
  p.BODY.velocity = speed
  p.grounded = false
  soft(p)
end)
events.on("together.session", function() noclip.set(false) end)
core.undo(function() noclip.set(false) end)
return noclip
