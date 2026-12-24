--[[ Crouching for real: the capsule that walls, spells and enemies touch gets shorter from the top, the feet stay where they
     are, and the eyes come down with it. A server script asks for it with me.crouch(on, share). Speed is none of its business. ]]
local body = { want = false, share = 0.7, amount = 0 }
local OVERHEAD = -bit32.bor(0xFE, 0x400, 0x800, 0xF000) - 1            -- everything but water, effects, players and enemies
local shape                                                             -- my capsule as the game made it

local function measure(p)
  local id = p:GetInstanceID()
  if shape and shape.id == id and alive(shape.capsule) then return shape end
  local c = p:GetComponent(CapsuleCollider)
  if not c then return nil end
  local v = c.center
  shape = { id = id, capsule = c, height = c.height, x = v.x, y = v.y, z = v.z }
  body.amount = 0
  return shape
end

function body.set(on, share)
  body.want = on == true
  if type(share) == "number" and share == share then body.share = clamp(share, 0.45, 1) end
end

--- Is there a ceiling in the way of standing up?
local function under(p, s, h)
  local c = s.capsule
  local r = c.radius * 0.9
  local top = s.y - s.height * 0.5 + h - r                              -- the middle of the round top, now
  return (Physics.SphereCast(p.transform:TransformPoint(vec(s.x, top, s.z)), r, Vector3.up, s.height - h + 0.02, OVERHEAD, "Ignore")) == true
end

--- Crouched, or on the way there, or not able to get up.
function body.down() return body.want or body.amount > 0.5 end

events.on("fixedUpdate", function()
  local p = game.player()
  if not p or not p.BODY then return end
  if not body.want and body.amount == 0 then return end
  local s = measure(p)
  if not s then return end
  local low = 1 - body.share
  local goal = body.want and 1 or 0
  if goal < body.amount and under(p, s, s.height * (1 - low * body.amount)) then goal = body.amount end
  local now = approach(body.amount, goal, Time.fixedDeltaTime * 7)
  if now == body.amount and s.share == body.share then return end
  body.amount, s.share = now, body.share
  local h = math.max(s.height * (1 - low * now), s.capsule.radius * 2)
  s.capsule.height = h
  s.capsule.center = vec(s.x, s.y - (s.height - h) * 0.5, s.z)          -- the feet don't move
  if p.BODY.drag < 1000 then                                            -- that much drag means sitting on a chair
    local e = p.HEAD.transform.localPosition
    p.HEAD.transform.localPosition = vec(e.x, 1 - (s.height - h), e.z)
  end
end)
events.on("sceneLoaded", function(_, _, additive) if not additive then shape, body.amount, body.want = nil, 0, false end end)

return body
