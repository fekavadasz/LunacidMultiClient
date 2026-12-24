--[[ Your own body, for when the camera stands behind you. It's built and moved like everybody else's, only that nobody has to
     send anything. The client says when: basics.camera, see its camera.lua. ]]
local mybody = {}
local mine
local function camera() local b = mods.get("lunacid.basics") return b and b.camera end

local function make()
  local r = remote.new(0, { Name = player_name(), Scene = "" })
  r.mine, r.has_state, r.known = true, true, true
  r.here = function() return me() ~= nil end
  r.swing = function(self) self.swing_t = 0 end                             -- the real weapon makes the noise
  return r
end

--- Is the camera out of the head? Then nobody sees what's in front of the eyes.
function mybody.outside() local c = camera() return c ~= nil and c.third == true end
--- Is it on screen?
function mybody.shown() return mine ~= nil and mine.visible == true and alive(mine.body) end
function mybody.swing() if mine then mine:swing() end end
function mybody.cast() if mine then mine:cast() end end
function mybody.flinch() if mine then mine:flinch() end end
function mybody.shot() if mine then mine.kick_t = 0 end end
function mybody.muzzle() return mybody.shown() and mine:muzzle() or nil end

events.on("lateUpdate", function()
  local cam, p, c = camera(), me(), con()
  if not cam then return end
  local on = cam.third and cam.body and p ~= nil and c ~= nil
  if not on then
    if mine and mine.visible then mine.visible = false if alive(mine.body) then mine.body.gameObject:SetActive(false) end end
    return
  end
  mine = mine or make()
  local d, w = c.CURRENT_PL_DATA, c.EQ_WEP
  local art = current_portrait() or ""
  if art ~= mine.art then mine:destroy() mine.art = art end
  mine.weapon = w and alive(w) and trim((w.name:gsub("%(Clone%)", ""):gsub("%d+$", ""))) or ""
  mine.pos, mine.yaw, mine.pitch = p.transform.position, p.transform.eulerAngles.y, p.ROT.x
  mine.health = clamp(d.PLAYER_H / math.max(1, c.PLAYER_MAX_HP), 0, 1)
  mine.block, mine.charging = w ~= nil and w.block_state == 1, w ~= nil and w.wep_state == 1
  mine.grounded, mine.swims, mine.crouched = p.grounded == true, p.Swimming == true, body.down() == true
  if not mine.visible then mine.visible = true if alive(mine.body) then mine.body.gameObject:SetActive(true) end end
  mine:tick()
end, 40)

events.on("sceneLoaded", function(_, _, additive) if not additive then if mine then mine:destroy() end mine = nil end end)
core.undo(function() if mine then mine:destroy() mine = nil end end)
return mybody
