--[[ Your own body, for when the camera stands behind you, or for looking down at it (Settings > Camera > See your body). It's built and moved like everybody else's, only that nobody has to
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
function mybody.shown() return mine ~= nil and mine.visible == true and not mine.first and alive(mine.body) end
function mybody.swing() if mine then mine:swing() end end
function mybody.cast() if mine then mine:cast() end end
function mybody.flinch() if mine then mine:flinch() end end
function mybody.shot() if mine then mine.kick_t = 0 end end
function mybody.muzzle() return mybody.shown() and mine:muzzle() or nil end

-- Seen from its own eyes the body has no head, which would be around the lens, and no arms, because the ones that hold the weapon are there
-- already. Without them it throws no shadow either.
local function trim_body(first)
  if mine.trimmed == first and mine.trimmed_of == mine.body or not first and not mine.trimmed then return end
  if mine.trimmed_of ~= mine.body then mine.shades = nil end
  mine.trimmed, mine.trimmed_of = first, mine.body
  local tiny = Vector3.one * (first and 0.001 or 1)
  for _, n in ipairs{ "Head", "ArmL", "ArmR" } do local b = mine.bones[n] if b then b.localScale = tiny end end
  if mine.rig then mine.rig:Trim(first) end
  if not mine.shades then mine.shades = {} for i, r in ipairs(components(mine.body, Renderer)) do mine.shades[i] = { r, r.shadowCastingMode } end end
  for _, s in ipairs(mine.shades) do if alive(s[1]) then s[1].shadowCastingMode = first and "Off" or s[2] end end
end

events.on("lateUpdate", function()
  local cam, p, c = camera(), me(), con()
  if not cam then return end
  local first = not cam.third and cam.below == true
  local on = (first or cam.third and cam.body) and p ~= nil and c ~= nil
  if on and first and (p.Swimming or c.CURRENT_PL_DATA.PLAYER_H <= 0) then on = false end      -- lying flat, the body would be all around the eyes
  if not on then
    if mine and mine.visible then mine.visible = false if alive(mine.body) then mine.body.gameObject:SetActive(false) end end
    return
  end
  mine = mine or make()
  local d, w = c.CURRENT_PL_DATA, c.EQ_WEP
  local art = current_portrait() or ""
  if art ~= mine.art then mine:destroy() mine.art = art end
  mine.first = first
  -- as far behind the eyes as a neck is, and further when the crouching back bends forward
  mine.back = first and (0.28 + 0.17 * mine.crouch) * mine.size or 0
  mine.weapon = not first and w and alive(w) and trim((w.name:gsub("%(Clone%)", ""):gsub("%d+$", ""))) or ""
  mine.pos, mine.yaw, mine.pitch = p.transform.position, p.transform.eulerAngles.y, p.ROT.x
  mine.health = clamp(d.PLAYER_H / math.max(1, c.PLAYER_MAX_HP), 0, 1)
  mine.block, mine.charging = w ~= nil and w.block_state == 1, w ~= nil and w.wep_state == 1
  mine.grounded, mine.swims, mine.crouched = p.grounded == true, p.Swimming == true, body.down() == true
  if not mine.visible then mine.visible = true if alive(mine.body) then mine.body.gameObject:SetActive(true) end end
  mine:tick()
  if alive(mine.body) then trim_body(first) end
end, 40)

events.on("sceneLoaded", function(_, _, additive) if not additive then if mine then mine:destroy() end mine = nil end end)
core.undo(function() if mine then mine:destroy() mine = nil end end)
return mybody
