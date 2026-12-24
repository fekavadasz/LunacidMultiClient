--[[ The admin menu's server half. It's a script like any other: change it, or write your own instead.
     Every request is checked here. What the menu shows or hides on somebody's PC protects nothing. ]]
local function state()
  local people = {}
  for _, p in ipairs(server.players()) do people[#people + 1] = { id = p.id, name = p.name, account = p.account, level = p:level(), ping = p:ping(), admin = p:is_admin() } end
  return { settings = server.settings(), scripts = server.scripts(), bans = server.bans(), admins = server.admins(), people = people }
end

local DO = {}
function DO.set(admin, key, value) if server.set(key, value) then server.log(admin.account .. " changed " .. tostring(key)) end end
function DO.script(admin, id, on) server.switch(tostring(id), on == true) server.log(admin.account .. (on and " started " or " stopped ") .. tostring(id)) end
function DO.restart(admin, id) server.console('restart "' .. tostring(id):gsub('"', "") .. '"', admin.account) end
function DO.kick(admin, id, reason) local p = server.player(tonumber(id) or -1) if p then server.log(admin.account .. " kicked " .. p.account) p:kick(tostring(reason or "")) end end
function DO.ban(admin, id, reason, hours) local p = server.player(tonumber(id) or -1) if p and not p:ban(tostring(reason or ""), tonumber(hours)) then admin:toast("The owner can't be banned") end end
function DO.unban(admin, id) server.unban(tonumber(id) or -1) end
-- Admins are made by serial, never by name: anybody can call themselves anything.
function DO.promote(admin, serial)
  for _, l in ipairs(server.console('admin add "' .. tostring(serial):gsub("[^%w]", "") .. '"', admin.account)) do admin:toast(l) server.log(admin.account .. ": " .. l) end
end
function DO.demote(admin, id)
  for _, l in ipairs(server.console("admin remove " .. math.floor(tonumber(id) or 0), admin.account)) do admin:toast(l) server.log(admin.account .. ": " .. l) end
end
function DO.goto_(admin, id) local p = server.player(tonumber(id) or -1) if p and p:pos() then admin:teleport(p:pos(), nil, p:level()) end end
local function bring(admin, p) p:teleport(admin:pos(), admin:yaw(), admin:level()) end                    -- also out of another map
function DO.bring(admin, id) local p = server.player(tonumber(id) or -1) if p and p.id ~= admin.id and admin:pos() then bring(admin, p) end end
function DO.spawn(admin)
  if not admin:pos() then return end
  local at = admin:pos()
  server.set("spawn", { level = admin:level(), at = { at.x, at.y, at.z }, yaw = admin:yaw() })
  admin:toast("Everybody starts here now")
end
function DO.console(admin, line)
  server.log(admin.account .. " > " .. tostring(line))
  for _, l in ipairs(server.console(tostring(line), admin.account)) do admin:send("line", l) end
end

server.receive("do", function(player, what, ...)
  if not player:is_admin() then return end
  local f = DO[what]
  if f then f(player, ...) end
  player:send("state", state())
end)
server.receive("look", function(player) if player:is_admin() then player:send("state", state()) end end)

server.command("bring", function(admin, words, line)
  if admin.id == 0 then admin:say("That's for somebody who stands somewhere.") return end
  if not admin:pos() then return end
  if line:lower() == "all" then
    local n = 0
    for _, p in ipairs(server.players()) do if p.id ~= admin.id then bring(admin, p) p:toast(admin.name .. " brought everybody here") n = n + 1 end end
    admin:say(n == 0 and "Nobody else is here." or n .. (n == 1 and " player" or " players") .. " brought to you.")
    return
  end
  local p = line ~= "" and server.split(line) or nil
  if not p then admin:say(line == "" and "/bring NAME, or /bring all" or "There's nobody called " .. line .. ".") return end
  if p.id == admin.id then admin:say("You're here already.") return end
  bring(admin, p)
  p:toast(admin.name .. " brought you here")
  server.log(admin.account .. " brought " .. p.account)
end, { help = "NAME or all: to where you stand, from any map", admin = true })

server.command("noclip", function(admin, words)
  local p = admin
  if words[1] then
    p = server.split(table.concat(words, " "))
    if not p then admin:say("There's nobody called " .. table.concat(words, " ") .. ".") return end
  elseif admin.id == 0 then admin:say("noclip NAME") return end
  p.data.noclip = not p.data.noclip
  p:noclip(p.data.noclip)
  p:toast(p.data.noclip and "noclip ON: look and go, Space up, crouch down, Shift fast" or "noclip OFF")
  if p.id ~= admin.id then admin:say(p.name .. ": noclip " .. (p.data.noclip and "on" or "off")) end
  server.log(admin.account .. ": noclip " .. (p.data.noclip and "on" or "off") .. " for " .. p.account)
end, { help = "fly through everything, again to stop. With a NAME: somebody else", admin = true })

-- Kept by serial, so leaving and coming back doesn't help.
local hushed = server.store{ muted = {} }
server.on("join", function(p) if hushed.muted[p.serial] then p:mute(true) end end)
local function hush(on) return function(admin, _, line)
  local p = line ~= "" and server.split(line) or nil
  if not p then admin:say(line == "" and (on and "/mute NAME" or "/unmute NAME") or "There's nobody called " .. line .. ".") return end
  hushed.muted[p.serial] = on or nil
  p:mute(on)
  p:toast(on and "You're muted in the voice chat" or "You may talk again")
  admin:say(p.name .. (on and " can't talk any more." or " can talk again."))
  server.log(admin.account .. (on and " muted " or " unmuted ") .. p.account)
end end
server.command("mute", hush(true), { help = "NAME: nobody hears them in the voice chat", admin = true })
server.command("unmute", hush(false), { help = "NAME", admin = true })

server.command("admin", function(player) if player.id ~= 0 then player:send("open") end end, { help = "the admin menu", admin = true })
