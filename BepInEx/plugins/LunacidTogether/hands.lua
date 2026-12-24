--[[ The arms in front of you are your character's. A model a server brought lends its own arms and fingers, a character of the
     game gets the game's hand in its skin with the sleeve it wears. For every weapon, the game's too. The work is in C#: core.hands. ]]
local hold = require "hold"
local looks = require "looks"
local worn                                          -- { id = the weapon, art = the portrait, hands = what core.hands gave }

local function off() local w = worn worn = nil if w and w.hands and alive(w.hands) then w.hands:Clear() Object.Destroy(w.hands) end end

events.on("lateUpdate", function()
  local p, c = me(), con()
  local cam, w = p and p.CAM1, c and c.EQ_WEP
  if not cam or not w or not alive(w) then worn = nil return end
  local art, id = current_portrait(), w:GetInstanceID()
  if not worn or worn.id ~= id or worn.art ~= art or worn.hands and not alive(worn.hands) then
    if worn and worn.id == id then off() end
    local look = looks.all[art]
    local ok, e = pcall(function()
      return core.hands(w.gameObject, look and look.model and assets.model(look.model) or nil, art or "", look and look.arms or 1)
    end)
    if not ok then
      print("The hands of " .. tostring(art) .. ": " .. tostring(e))
      ok, e = pcall(core.hands, w.gameObject, nil, art or "", 1)               -- better the game's hands than none
    end
    worn = { id = id, art = art, hands = ok and e or nil }
  end
  if not worn.hands then return end
  local held, shown, right, left, same = hold.now()
  if same ~= id then shown, right, left = true, 0, 0 end
  worn.hands.Visible = shown ~= false and not mybody.outside()
  local t = hold.trigger_at()
  if t then worn.hands:Point(t) end
  worn.hands:Place(cam.transform, right or 0, left or 0)
end, 60)

core.undo(off)
