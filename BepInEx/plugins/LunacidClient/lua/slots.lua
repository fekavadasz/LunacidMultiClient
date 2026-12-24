-- 1, 2 and 3: the weapons. The third place is only there on servers that want it, see src/ThirdHand.cs.

local down, wanted, until_ = {}, nil, 0
events.on("update", function()
  local free = me() ~= nil and con() ~= nil and con().Current_Gameplay_State == 0 and not me().Freeze and not ui.typing() and not (ui.pointer() and ui.over())
  for i = 1, 3 do
    local now = binds.held("Weapon " .. i)
    if now and not down[i] and free then wanted, until_ = i, Time.unscaledTime + 1 end
    down[i] = now
  end
  if not wanted then return end
  if not free or Time.unscaledTime > until_ then wanted = nil return end
  if core.hand(wanted) ~= "wait" then wanted = nil end                    -- in the middle of a swing: right after it
end)
