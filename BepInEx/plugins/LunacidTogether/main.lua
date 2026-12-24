--[[ Lunacid Together: shared enemies, objects, spells and loot, and player versus player.

     main     settings, the connection, who is where
     world    enemies, breakables, levers, loose props
     casts    spells, arrows, thrown things and summons
     loot     shared pickups
     pvp      hits between players
     remote   what your friends look like
     hold     weapons that scripts bring along, in your own hands
     join     the way into a server and out of it, characters, coming back to life
     ops      orders from the server: give, take, teleport
     bridge   the game's events, for the server's scripts
     scripts  what the server's scripts run here. fence is what they run in
     menu     characters and nameplates
     chat     T
     voice    voice chat
     sounds   sounds and music the server plays

     For other mods: local together = mods.get("lunacid.together"). The functions are at the end of this file,
     the events are together.session, together.shared, together.message, together.granted, together.respawned
     and together.hit. ]]
local old = read_cfg("lunacid.together.cfg") or {}
local function was(section, key) return old[section] and old[section][key] end
local function flag(section, key, default) local v = was(section, key) if v == nil then return default end return v:lower() == "true" end

settings = config{
  name = was("Player", "Name") or "", character = "", chat_key = "T",
  save_slot = 0, save_back = false,                -- which save comes along to a server, and whether progress there goes back into it
  levers = flag("Sync", "Levers", true), objects = flag("Sync", "Breakables", true),
}

DEFAULT_PORT = Wire.DefaultPort
session = Session(Wire.Protocol)
Wire.Define(session)                               -- the messages are listed in the C# file both sides are built from
EVERYONE = 255

local writer = PacketWriter()
--- Starts a message. Finish it with session:Send(name, w, target).
function packet() return writer:reset() end

-- ---------------------------------------------------------------- rules: set by the server, the same for everybody

rules = { pvp = true, loot = true, warp = true, roam = true, damage = 0.5, name = "", voice = "all", voice_range = 30 }

-- ---------------------------------------------------------------- who I am, where I am

function me() return game.player() end
function con() return game.control() end
--- The level's name, or the custom map's.
function here_name() return maps.current() or game.scene() end

local steam
--- Steam name, or the character's name when the game runs without Steam.
function default_name()
  if steam == nil then
    -- asking SteamManager when it isn't there yet would create it, so look first and try again later
    local ok, name = pcall(function()
      if not Object.FindObjectOfType(SteamManager) then return nil end
      return SteamManager.Initialized and import("Steamworks.SteamFriends").GetPersonaName() or ""
    end)
    if ok then steam = name else steam = "" end
  end
  if steam and steam ~= "" then return steam end
  local d = game.data()
  return d and d.PLAYER_NAME and d.PLAYER_NAME ~= "" and d.PLAYER_NAME or "Wanderer"
end
function player_name() return trim(settings.name) ~= "" and settings.name or default_name() end

function toast(s, color) ui.toast(s, { color = color }) end

--- JSON only knows text as keys. This makes the numbers numbers again.
function numbered(t)
  if type(t) ~= "table" then return t end
  local r = {}
  for k, v in next, t do r[type(k) == "string" and #k < 16 and k:find("^%-?%d+$") and tonumber(k) or k] = numbered(v) end
  return r
end

body = require "body"
world = require "world"
casts = require "casts"
pvp = require "pvp"
loot = require "loot"
remote = require "remote"
join = require "join"
noclip = require "noclip"
ops = require "ops"
bridge = require "bridge"
looks = require "looks"
kit = require "kit"
hold = require "hold"
mybody = require "mybody"
scripts = require "scripts"
chat = require "chat"
voice = require "voice"
sounds = require "sounds"

function leave()
  if session.Online and join.stage == "playing" then join.report() pcall(join.tick) end          -- the last word
  if session.Online or session.Connecting then session:Close(nil) end
end

-- ---------------------------------------------------------------- the connection talks

remotes = {}                      -- the others, by number
local met = {}                    -- those in my area right now
local announced = ""
local look_sent

function remote_of(id)
  if remotes[id] then return remotes[id] end
  if id == session.MyId then return nil end
  local info = session.Players[id]
  if not info then return nil end
  remotes[id] = remote.new(id, info)
  return remotes[id]
end

--- Is anybody else here?
function company() for _, r in pairs(remotes) do if r:here() then return true end end return false end

local function clear_remotes()
  for _, r in pairs(remotes) do r:destroy() end
  if not session.Online then remotes = {} end        -- across areas we still know who everybody is
end

function kill_feed(killer, victim)
  local function name(id) if id == session.MyId then return "You" end local p = session.Players[id] return p and p.Name .. "&r" or "Someone" end
  toast(victim == session.MyId and "You were slain by " .. name(killer) or name(victim) .. (killer == session.MyId and " was slain by you" or " was slain by " .. name(killer)), "bad")
end

local heard = {
  state = function(id, r, who) if who then who:read(r) end end,
  swing = function(id, r, who) if who then who:swing() end end,
  look = function(id, r, who) if who then who:read_look(r) end end,
  hurt = function(id, r, who) if who then who:flinch() end end,
  hit = function(id, r) pvp.take(id, r) end,
  hit_result = function(id, r, who) pvp.read_result(id, r, who) end,
  kill = function(id, r) kill_feed(r:u8(), id) end,
  impact = function(id, r) if con() then pvp.read_impact(r) end end,
  cast = function(id, r, who) if who then who:cast() end if con() then casts.read_cast(id, r) end end,
  cast_pose = function(id, r) casts.read_pose(id, r) end,
  cast_gone = function(id, r) casts.read_gone(id, r) end,
  cast_hit = function(id, r) casts.read_hit(r) end,
  loot = function(id, r) loot.read(r) end,
  chat_line = function(id, r) chat.read_line(id, r) end,
  op = function(_, r) local ok, t = pcall(json.decode, r:str(4000)) if ok and type(t) == "table" then ops.run(numbered(t)) end end,          -- { "respawn", level = ... } travels as { "1": "respawn", ... }
  start = function(_, r) local ok, t = pcall(json.decode, r:str(60000)) if ok and type(t) == "table" then join.start(t) end end,
  to_client = function(id, r) if id == 0 then scripts.from_server(r:str(32000)) end end,
  res_data = function(id, r) scripts.data(id, r) end,
  voice = function(id, r) voice.read(id, r) end,
  voice_info = function(id, r) voice.read_info(id, r) end,
  mod = function(id, r)
    local channel, text = r:str(32), r:str(8000)
    local ok, t = pcall(json.decode, text)
    if ok then events.fire("together.message", channel, id, t) end
  end,
}

session:add_Received(function(kind, sender, r)
  local ok, e = pcall(function()
    local who = remote_of(sender)
    if heard[kind] then heard[kind](sender, r, who) else world.receive(kind, sender, r, who) end
  end)
  if not ok then print("Bad " .. kind .. " from #" .. sender .. ": " .. tostring(e)) end
end)

session:add_RosterChanged(function()
  look_sent = nil                 -- somebody may be new: introduce ourselves again
  for _, id in ipairs(keys(remotes)) do
    local info = session.Players[id]
    if not info then remotes[id]:destroy() remotes[id] = nil casts.forget_player(id) met[id] = nil
    else
      remotes[id].info = info
      if not remotes[id]:here() then remotes[id]:destroy() end
    end
  end
  for id, p in each(session.Players) do
    if id ~= session.MyId then
      local here = world.scene ~= "" and p.Scene == world.scene
      if here and not met[id] then met[id] = true casts.show_to(id)
      elseif not here and met[id] then met[id] = nil casts.forget_player(id) end
    end
  end
  world.refresh_authority()
  join.listed()
end)

session:add_SharedChanged(function(key)
  local ok, t = pcall(json.decode, session.Shared[key])
  if not ok then return end
  if key == "rules" then rules = { pvp = t.pvp == true, loot = t.loot == true, warp = t.warp == true, roam = t.roam ~= false, damage = clamp(tonumber(t.damage) or 0.5, 0.1, 2), name = tostring(t.name or ""), description = tostring(t.description or ""), voice = t.voice == "near" and "near" or t.voice == "off" and "off" or "all", voice_range = clamp(tonumber(t.voice_range) or 30, 2, 500) } return end
  if key == "events" then bridge.sheet(t) return end
  if key == "resources" then scripts.sheet(t) return end
  events.fire("together.shared", key, t)
end)

session:add_Notice(function(s)
  print(s)
  if s == "Connected" then events.fire("together.session") else toast(s, "bad") end
end)

session:add_Closed(function()
  announced = ""
  met = {}
  clear_remotes()
  pvp.reset() casts.clear()
  world.refresh_authority()
  join.closed(session.Status)
  events.fire("together.session")
end)

core.undo(function() session:Close(nil) net.Remove(session) for _, r in pairs(remotes) do r:destroy() end end)
events.on("quit", function() session:Close(nil) end)

-- ---------------------------------------------------------------- the loop

events.on("sceneLoaded", function(_, _, additive)
  if additive then return end
  look_sent, announced, met = nil, "", {}
  pvp.reset() casts.clear() clear_remotes()
  if session.Online then session:EnterScene("") end                -- tell the others we left the old area until the new one is ready
  world.index()
end, 100)

local function send_state(p, c)
  local d, w = c.CURRENT_PL_DATA, c.EQ_WEP
  local f = 0
  if w and w.block_state == 1 then f = 1 end
  if w and w.wep_state == 1 then f = f + 2 end
  if p.grounded then f = f + 4 end
  if p.Swimming then f = f + 8 end
  if body.down() then f = f + 16 end
  local rot = p.ROT
  session:Send("state", packet():vec3(p.transform.position):f32(rot.y):f32(rot.x):f32(clamp(d.PLAYER_H / math.max(1, c.PLAYER_MAX_HP), 0, 1)):u8(f))
end

--- Portrait and held weapon, whenever either changes.
local function send_look(c)
  local art = c.MENU and c.MENU.C_ART
  local face = art and art[c.CURRENT_PL_DATA.PLAYER_ART]
  face = face and face.name or ""
  local weapon = c.EQ_WEP and trim((c.EQ_WEP.name:gsub("%(Clone%)", ""):gsub("%d+$", ""))) or ""        -- weapons carry their level in the name: "RAPIER07"
  local now = face .. "|" .. weapon
  if now == look_sent then return end
  look_sent = now
  session:Send("look", packet():str(face):str(weapon))
end

local next_state, next_look = 0, 0
local TICK = 1 / 128                             -- as often as the server ticks. A game that makes fewer pictures sends one with each
events.on("update", function()
  if not session.Online then return end
  join.tick()
  casts.tick()
  local p, c = me(), con()
  if p and announced == "" and join.stage == "playing" then
    announced = here_name()
    world.scene = announced
    session:EnterScene(announced)
    pvp.spawn = p.transform.position
  end
  if p and Time.unscaledTime >= next_state then
    next_state = math.max(next_state + TICK, Time.unscaledTime - TICK)          -- counted on from the last one, or it'd be fewer than it says
    send_state(p, c)
    if Time.unscaledTime >= next_look then next_look = Time.unscaledTime + 0.05 send_look(c) end
  end
  world.tick()
end)

events.on("lateUpdate", function()
  if not session.Online then return end
  world.move_puppets()
  casts.move_ghosts()
  for _, r in pairs(remotes) do r:tick() end
end)

-- The game freezes time when it loses focus. Online that would freeze everyone's enemies.
hook.before("CONTROL", "OnApplicationFocus", function(_, call)
  if not session.Online then return end
  Time.timeScale = 1
  AudioListener.pause = not call.focus
  return false
end)

-- Started outside Steam, the game asks Steam to start it again and then forgets to quit, so you end up with two. This small file stops that.
if not core.exists(core.game .. "/steam_appid.txt") then core.write(core.game .. "/steam_appid.txt", "1745510") print("Wrote steam_appid.txt; from the next start the game opens only once") end

-- ---------------------------------------------------------------- warp

function can_warp(r)
  return rules.warp and rules.roam ~= false and me() ~= nil and con().Current_Gameplay_State ~= -100 and r.has_state and r.info.Scene ~= ""
    and (r:here() or maps.all[r.info.Scene] ~= nil or Application.CanStreamedLevelBeLoaded(r.info.Scene))
end

function warp(r)
  if not can_warp(r) then return end
  if r:here() then game.teleport(r.pos) return end
  local p = r.pos - Quaternion.Euler(0, r.yaw, 0) * Vector3.forward * 1.2
  maps.go(r.info.Scene, vec(p.x, r.pos.y, p.z), r.yaw)
end

-- ---------------------------------------------------------------- for other mods

api = {
  --- Whoever does the fighting (a server script, through the fence) puts its functions here: attack(victim, strike), accept(attacker, strike), push(strike), landed(victim, flags), block(), delay()
  combat = nil,
  online = function() return session.Online end,
  --- Nobody's game is the server any more, not even the host's. Kept for mods that ask.
  is_host = function() return false end,
  is_admin = function() return session.Online and join.admin end,
  pvp_on = function() return session.Online and rules.pvp end,
  toast = toast,
  my_id = function() return session.MyId end,
  --- { [number] = name }
  players = function() local t = {} for id, p in each(session.Players) do t[id] = p.Name end return t end,
  --- The server's notice board: its scripts put things there with server.share(key, value). Arrives as together.shared(key, value).
  shared = function(key) local s = session.Shared[key] return s and json.decode(s) end,
  --- To the players in my area, or to one. Arrives as together.message(channel, sender, value).
  send = function(channel, value, to) if session.Online then session:Send("mod", packet():str(channel):str(json.encode(value, false)), to or EVERYONE) end end,
  --- Where somebody's body is, or nil.
  body = function(id) local r = remotes[id] return r and alive(r.body) and r.body.position or nil end,
  --- Is a living player close and in front of me?
  opponent_ahead = function(distance, angle)
    local p = me()
    if not p then return false end
    for _, r in pairs(remotes) do
      if r:here() and alive(r.body) and r.health > 0 then
        local to = r.body.position - p.transform.position
        if to.magnitude < distance and Vector3.Angle(p.transform.forward, to) < angle then return true end
      end
    end
    return false
  end,
}

require "menu"
require "hands"

-- ---- for the main menu
api.join, api.leave = function(address, port, password, via) return join.to(address, port, password, via) end, function() leave() end
--- "connecting", "downloading", "loading", "playing" or nil; how far the download is, 0 to 1
api.stage = function() return join.stage, scripts.bytes > 0 and scripts.got / scripts.bytes or 1, scripts.bytes end
--- Why the last visit ended. Asking takes it away.
api.trouble = function() local t = join.trouble join.trouble = nil return t end
api.settings, api.saves, api.portraits, api.portrait, api.choose_portrait, api.default_name = settings, join.saves, portraits, account_portrait, choose_portrait, default_name
api.name = player_name
--- Who's here, for the client's Players page: { id, name, level, me, warp = can I jump there }
api.roster = function()
  local l = {}
  for id, p in each(session.Players) do local r = remotes[id] l[#l + 1] = { id = id, name = p.Name, level = p.Scene, me = id == session.MyId, warp = r ~= nil and can_warp(r) == true, voice = voice.state(id), muted = voice.muted(id) } end
  return l
end
api.warp = function(id) local r = remotes[id] if r then warp(r) end end
api.server = function() return rules.name, rules.description, session.Ping, rules.pvp, rules.loot, rules.roam, session.Address, session.Port end
api.voice = voice
api.mute = function(id, on) voice.mute(id, on) end
api.say = chat.send
--- What was said since the last time somebody asked, for the console.
local heard_ = {}
events.on("together.chat", function(s) heard_[#heard_ + 1] = s if #heard_ > 50 then table.remove(heard_, 1) end end)
api.heard = function() local l = heard_ heard_ = {} return l end
--- Are we in a level of the story, with something to lose?
api.in_story = function() return join.stage == nil and me() ~= nil end
return api
