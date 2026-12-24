local cfg = config{ health = 1.5, speed = 1.3, champions = 0.1 }

events.on("enemyStarted", function(e)
  e.health = e.health * cfg.health
  e.health_max = e.health_max * cfg.health
  e.aggro_run_speed = e.aggro_run_speed * cfg.speed
  if math.random() < cfg.champions then                                  -- now and then a big red one
    e.health = e.health * 3 e.health_max = e.health_max * 3
    e.transform.localScale = e.transform.localScale * 1.4
    content.paint(e.gameObject, function(m) if m:HasProperty("_Color") then m.color = "#FF6A5A" end end)
  end
end)

ui.window{ key = "F5", title = "Meaner enemies", width = 420, accent = "#FF6A5A", draw = function(g)
  g:note("Counts for enemies that show up from now on.")
  cfg.health = g:slider("Health", cfg.health, 0.5, 5, 0.1, "%")
  cfg.speed = g:slider("Speed", cfg.speed, 0.5, 3, 0.1, "%")
  cfg.champions = g:slider("Champions", cfg.champions, 0, 1, 0.05, "%")
end }
