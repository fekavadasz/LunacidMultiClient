content.material("Star Iron", { description = "Still warm from the fall." })

content.weapon("STAR RAPIER", {
  base = "RAPIER", name = "Star Rapier", description = "Light as a thought.",
  damage = 14, reach = 3.5, cooldown = 0.35, element = "Light", tint = "#9FC8FF", scale = 1.1,
  recipe = { "Star Iron", "Star Iron", "Star Iron" },
})

content.item("Feather Tea", {
  base = "Bomb", name = "Feather Tea", description = "Half your health, and a light step for ten seconds.",
  use = function()
    local p = game.player()
    game.heal(0.5)
    p.gravity = p.gravity * 0.4
    after(10, function() if alive(p) then p.gravity = p.gravity / 0.4 end end)
    ui.toast("You feel light")
    return true
  end,
})

content.loot{ kind = "material", name = "Star Iron", chance = 8 }      -- everything that drops something may drop it
content.shop{ kind = "item", name = "Feather Tea", cost = 40, count = 5 }
