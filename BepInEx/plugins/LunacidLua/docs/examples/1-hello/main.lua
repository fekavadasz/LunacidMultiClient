-- A second jump in the air, and a sign that says how fast you are.
local jumps = 0

events.on("playerJump", function(p)
  if p.grounded then jumps = 1 return end
  if jumps ~= 1 or p.Swimming or p.Freeze then return end
  jumps = 2
  local v = p.BODY.velocity
  p.BODY.velocity = vec(v.x, p:CalculateJumpVerticalSpeed(), v.z)
  game.effect("ITEMS/PUFF", p.transform.position)
end)

ui.hud(function(g, w, h)
  local p = game.player()
  if not p then return end
  local v = p.BODY.velocity
  g:write(w - 170, h - 50, 150, 30, string.format("%.1f m/s", math.sqrt(v.x * v.x + v.z * v.z)), { align = "right", size = 18 })
end)
