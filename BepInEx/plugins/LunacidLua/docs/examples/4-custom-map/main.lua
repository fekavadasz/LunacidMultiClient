local STONE = assets.paint(64, 64, function(x, y)                         -- bricks from code; a file works just as well
  local row = math.floor(y / 16)
  local edge = y % 16 < 1 or (x + row % 2 * 16) % 32 < 1
  local v = edge and 0.16 or 0.34 + math.random() * 0.07
  return v, v * 0.97, v * 1.08
end, true)

maps.add("The Small Keep", {
  spawn = vec(0, 1.1, -7), yaw = 0, sky = "#0B0D1C", light = "#30344A", fog = { "#0B0D1C", 12, 60 },
  borrow = { SEWER_A1 = { guard = "SLIME" } },
  build = function(m)
    local wall = { texture = STONE, tile = { 5, 2 }, surface = "STONE" }
    m:room(vec(0, 0, 0), vec(18, 6, 18), { texture = STONE, tile = { 6, 2 }, surface = "STONE", doors = { north = 3 }, ceiling = false })
    m:room(vec(0, 0, 19), vec(10, 4, 19), { texture = STONE, tile = { 4, 2 }, surface = "STONE", doors = { south = 3 } })
    for _, c in ipairs{ vec(-6, 0, -6), vec(6, 0, -6), vec(-6, 0, 6), vec(6, 0, 6) } do
      m:pillar(c + vec(0, 1.5, 0), vec(1, 1.5, 1), wall)
      m:light(c + vec(0, 3.6, 0), { color = "#FFB060", range = 9, intensity = 1.6, flicker = 0.35 })
    end
    m:ramp(vec(-8, 0, 0), vec(-8, 3, 7), 2, wall)
    m:box(vec(-4, 2.9, 7.8), vec(9, 0.2, 2), wall)
    m:put("guard", vec(0, 0, 22))
    m:drop("item", "Bomb", vec(-1, 3, 7.8))
    m:sun(vec(50, 30, 0), { color = "#8090FF", intensity = 0.25 })

    local chest = m:box(vec(0, 0.5, 27), vec(1.4, 1, 0.8), { color = "#7A5230", surface = "WOOD" })
    local opened
    m:use(chest, "Open", function()
      if opened then return end
      opened = true
      game.give("gold", 50)
      ui.toast("50 coins")
    end)
  end,
})

local back
events.on("update", function()
  if not keydown("F4") or not game.playing() then return end
  if maps.current() then maps.go(back and back[1] or "HUB_01", back and back[2] or vec(0, 1, 0))
  else back = { game.scene(), game.player().transform.position } maps.go("The Small Keep") end
end)
