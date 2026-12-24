-- Runs only on the server. Nobody else ever sees this file.
local data = server.store{ kills = {} }              -- kept between server starts

server.on("join", function(player)
  server.say(player.name .. " joined")
  player:say("Welcome! /help shows the commands.")
end)

server.on("leave", function(player) server.say(player.name .. " left") end)

server.on("died", function(victim, killer)
  if killer then data.kills[killer.name] = (data.kills[killer.name] or 0) + 1 end
end)

server.command("kills", function(player)
  local l = keys(data.kills)
  table.sort(l, function(a, b) return data.kills[a] > data.kills[b] end)
  if #l == 0 then player:say("Nobody has killed anybody yet.") end
  for i = 1, math.min(5, #l) do player:say(i .. ". " .. l[i] .. "  " .. data.kills[l[i]]) end
end, "the best five")

server.command("heal", function(player)
  if time() < (player.data.healed or 0) + 30 then player:say("Only every 30 seconds.") return end
  player.data.healed = time()
  player:heal()
end, "full health, every 30 seconds")

server.command("goto", function(player, words)
  local other = words[1] and server.player(words[1])
  if not other or not other:pos() then player:say("Nobody here is called that.") return end
  player:teleport(other:pos(), nil, other:level())
end, { help = "name", admin = true })
