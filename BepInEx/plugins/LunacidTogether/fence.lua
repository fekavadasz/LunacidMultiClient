--[[ The world a client script from a server lives in.

     It comes from somebody else's PC, so it must not be able to do what a mod can. It never gets hold of an object of
     the game or of Unity: only numbers, text, plain tables and handles that mean nothing outside this file. No files, no
     classes, no hooks, no other mods. Every call is stopped if it runs too long. ]]
local fence = {}
local MAX_OBJECTS = 1500
local SOLID = -bit32.bor(0xFE, 0x400, 0x800, 0xF000) - 1            -- everything but water, effects, players and enemies
local unpack = table.unpack
local wild = require "wild"

-- ---------------------------------------------------------------- vectors made of nothing but Lua

local V = {} V.__index = V
local function vec3(x, y, z) return setmetatable({ x = tonumber(x) or 0, y = tonumber(y) or 0, z = tonumber(z) or 0 }, V) end
local function both(f) return function(a, b) if type(a) == "number" then a = vec3(a, a, a) elseif type(b) == "number" then b = vec3(b, b, b) end return vec3(f(a.x, b.x), f(a.y, b.y), f(a.z, b.z)) end end
V.__add, V.__sub = both(function(a, b) return a + b end), both(function(a, b) return a - b end)
V.__mul, V.__div = both(function(a, b) return a * b end), both(function(a, b) return a / b end)
V.__unm = function(a) return vec3(-a.x, -a.y, -a.z) end
V.__eq = function(a, b) return a.x == b.x and a.y == b.y and a.z == b.z end
V.__tostring = function(a) return string.format("(%.1f, %.1f, %.1f)", a.x, a.y, a.z) end
function V:len() return math.sqrt(self.x * self.x + self.y * self.y + self.z * self.z) end
function V:unit() local l = self:len() return l > 0 and self / l or vec3() end
function V:dot(b) return self.x * b.x + self.y * b.y + self.z * b.z end

local function finite(n, d) n = tonumber(n) if not n or n ~= n or n > 1e6 or n < -1e6 then return d or 0 end return n end
--- Theirs to ours, and ours to theirs.
local function V3(t, d) if type(t) ~= "table" then return d or Vector3.zero end return vec(finite(t.x or t[1]), finite(t.y or t[2]), finite(t.z or t[3])) end
local function out(v) return vec3(v.x, v.y, v.z) end

-- the same, only much lighter: this is what runs, the lines above are for reading and for a core without it
if core.vectors then vec3, V3, out = core.vectors(V) end

local function pick(from, names) local r = {} for n in names:gmatch("%S+") do r[n] = from[n] end return r end

--- What a value may look like on its way in. Everything else becomes nil.
local function plain(v, depth)
  local t = type(v)
  if t == "number" or t == "string" or t == "boolean" then return v end
  if t ~= "table" or (depth or 0) > 6 then return nil end
  local r = {}
  for k, x in next, v do if type(k) == "string" or type(k) == "number" then r[k] = plain(x, (depth or 0) + 1) end end
  return r
end
fence.plain = plain

--- files: { ["path"] = where it really is }. tell(event, args) sends to the server part.
function fence.new(name, files, tell)
  local E = {}
  local box = core.sandbox(name, E, 3000000)
  local objects, images, made = {}, {}, 0
  local listeners = {}
  local ext = function(p) return p:match("%.(%w+)$") end
  local function file(p, ...)
    p = tostring(p)
    if not files[p] then error("this server has no file " .. p, 3) end
    for _, e in ipairs{ ... } do if ext(p):lower() == e then return files[p] end end
    error(p .. " isn't the right kind of file", 3)
  end

  -- the harmless half of Lua, as copies, so nothing here can change what everybody else uses
  for n, f in pairs(pick(_G, "assert error ipairs next pairs pcall select tonumber tostring type rawget rawset rawequal")) do E[n] = f end
  E.unpack = table.unpack
  E.string = pick(string, "byte char find format gmatch gsub len lower match rep reverse sub upper")
  E.string.rep = function(s, n) s, n = tostring(s), math.floor(finite(n)) if #s * n > 200000 then error("that text is too long", 2) end return string.rep(s, math.max(0, n)) end
  E.bit32 = pick(bit32, "band bor bxor bnot lshift rshift")
  E.table = pick(table, "concat insert remove sort unpack pack")
  E.math = {} for k, v in pairs(math) do E.math[k] = v end
  E.os = pick(os, "time clock date difftime")
  E.json = { encode = function(t) return json.encode(plain(t), false) end, decode = function(s) return json.decode(tostring(s)) end }
  E.setmetatable = function(t, m) if type(t) ~= "table" then error("setmetatable needs a table", 2) end return setmetatable(t, m) end
  E.getmetatable = function(t) if type(t) ~= "table" then return nil end return getmetatable(t) end
  E._G = E
  for n, f in pairs(pick(_G, "clamp lerp round approach contains filter map keys count trim split lines copy class")) do E[n] = f end
  E.vec = vec3
  E.dist = function(a, b) return (a - b):len() end
  E.print = function(...) local t = { ... } for i = 1, select("#", ...) do t[i] = tostring(t[i]) end print("[server: " .. name .. "] " .. table.concat(t, "  ", 1, select("#", ...))) end

  -- ---- time
  local function handle(h) return { remove = function() h.remove() end } end
  local function fn(f) if type(f) ~= "function" then error("expected a function", 3) end return f end
  E.after = function(t, f) return handle(after(finite(t), fn(f), true)) end
  E.every = function(t, f) return handle(every(math.max(0.02, finite(t, 1)), fn(f), true)) end
  E.start = function(f, ...) return handle(start(fn(f), ...)) end
  E.wait = function(x) if not core.waiting() then error("wait() only works inside start(function() ... end)", 2) end return coroutine.yield(type(x) == "function" and x or x and finite(x) or nil) end
  E.time = function() return Time.unscaledTime end

  -- ---- events
  E.on = function(event, f) event = tostring(event) fn(f) local l = {} for i, x in ipairs(listeners[event] or {}) do l[i] = x end l[#l + 1] = f listeners[event] = l return { remove = function() listeners[event] = filter(listeners[event], function(x) return x ~= f end) end } end
  local function fire(event, ...) -- a new list whenever somebody comes or goes, so nothing has to be copied for every picture
    local l, a = listeners[event] if not l then return nil end for i = 1, #l do local f = l[i] local r = f(...) if a == nil and r ~= nil then a = r end end return a end
  local budget, budget_at = 0, 0
  E.server = { send = function(event, ...)
    if Time.unscaledTime - budget_at > 1 then budget, budget_at = 0, Time.unscaledTime end
    budget = budget + 1
    if budget > 60 then return end                                         -- more than sixty a second is a mistake
    tell(tostring(event):sub(1, 60), plain{ ... })
  end }

  -- ---- me and the others
  local function P() return me() end
  local M = {}
  M.id = function() return session.MyId end
  M.name = function() return player_name() end
  M.playing = function() return P() ~= nil end
  M.level = function() return here_name() end
  M.pos = function() local p = P() return p and out(p.transform.position) or vec3() end
  M.look = function() local c = Camera.main return c and out(c.transform.forward) or vec3(0, 0, 1) end
  M.eyes = function() local c = Camera.main return c and out(c.transform.position) or vec3() end
  M.velocity = function() local p = P() return p and out(p.BODY.velocity) or vec3() end
  M.grounded = function() local p = P() return p ~= nil and p.grounded end
  M.health = function() local d = game.data() return d and P() and d.PLAYER_H or 0 end
  M.max_health = function() local c = con() return c and c.PLAYER_MAX_HP or 0 end
  local held_id, held_name = nil, ""                                       -- asked for every picture, and a name takes some cutting
  M.weapon = function()
    local c = con()
    local w = c and c.EQ_WEP
    if not w then return "" end
    local id = w:GetInstanceID()
    if id ~= held_id then held_id, held_name = id, game.bare((w.name:gsub("%(Clone%)", ""))) end
    return held_name
  end
  --- on_foot = true: you stay on the ground, otherwise you take off.
  M.set_velocity = function(v, on_foot) local p = P() if p then p.BODY.velocity = Vector3.ClampMagnitude(V3(v), 200) if on_foot ~= true then p.grounded = false end end end
  M.push = function(v) local p = P() if p then p.BODY.velocity = Vector3.ClampMagnitude(p.BODY.velocity + V3(v), 200) p.grounded = false end end
  M.teleport = function(v, yaw) if P() then game.teleport(V3(v), yaw and finite(yaw)) end end
  M.heal = function(n) local d, c = game.data(), con() if P() then d.PLAYER_H = clamp(d.PLAYER_H + finite(n), 0.1, c.PLAYER_MAX_HP) d.PLAYER_B = d.PLAYER_H end end
  M.hurt = function(n) local p = P() if p then p:Hurt(Vector2(clamp(finite(n), 0, 9999), 0)) end end
  M.message = function(s) game.message(ui.tags(tostring(s):sub(1, 300))) end
  -- factors go away again when the script stops, however it stops
  local mine, frozen, flats = {}, false, {}                                          -- "mine" stands for this script wherever several can want something
  local function factor(field) return function(k) ops.tweak(mine, field, clamp(finite(k, 1), 0, 20)) end end
  M.speed, M.jump, M.gravity = factor("speed"), factor("jumpHeight"), factor("gravity")
  local function eye() local c = Camera.main return c and c.transform end
  --- Where a thing in the right hand would be.
  M.hand = function() local e = eye() return e and out(e.position + e.right * 0.28 - e.up * 0.24 + e.forward * 0.35) or vec3() end
  M.frozen = function() local p = P() return p == nil or p.Freeze == true or con().Current_Gameplay_State < 0 end
  M.swimming = function() local p = P() return p ~= nil and p.Swimming == true end
  M.walk_speed = function() local p = P() return p and p.speed or 0 end
  M.fall_gravity = function() local p = P() return p and p.gravity or 0 end
  --- Which way the movement keys point, seen from the player. Up to one long.
  M.wish = function() local p = P() return p and out(p.transform:TransformDirection(vec(p.horizontal, 0, p.vertical))) or vec3() end
  --- Is there floor, or anything else, right under the feet?
  M.touching = function(reach)
    local p = P()
    local c = p and p:GetComponent(CapsuleCollider)
    if not c then return false end
    return (Physics.SphereCast(p.transform:TransformPoint(c.center), c.radius * 0.9, Vector3.down, c.height * 0.5 - c.radius * 0.9 + clamp(finite(reach, 0.2), 0, 2), SOLID, "Ignore")) == true
  end
  --- How fast a jump goes up, and the sound of one.
  M.jump_speed = function() local p = P() return p and p:CalculateJumpVerticalSpeed() or 0 end
  M.jump_sound = function() local p = P() local f = p and p:GetComponent(Player_Feet) if f then f:Jump() end end
  --- A fall counts from here, not from where it began.
  M.no_fall = function() local p = P() local f = p and p:GetComponent(Player_Feet) if f then f.fall_dist = p.transform.position.y end end
  --- Your own sounds for your feet instead of the game's: f("step"), f("land") and f("jump"). In water they stay the game's. The end of the script brings them back.
  M.feet = function(f)
    fn(f)
    local feet
    local function mute(s, on) if alive(s) then if s.FAS then s.FAS.mute = on end if s.FAS2 then s.FAS2.mute = on end end end
    box:own(function()
      hook.before("Player_Feet", "Step", function(s)
        feet = s
        local p = P()
        local wet = p ~= nil and p.Swimming == true
        mute(s, not wet)                                                          -- only mute: the game waits for the end of its own step before it calls something a fall
        if not wet then f(s.falling and "land" or "step") end
      end)
      hook.before("Player_Feet", "Jump", function(s) feet = s mute(s, true) f("jump") end)
      core.undo(function() if feet then mute(feet, false) end end)
    end)
  end
  M.admin = function() return join.admin end
  --- What they set in their own Settings > Account: { name, icon }. icon is the name of a portrait, see content.portraits. A server's own characters don't change it.
  M.account = function() local i = account_portrait() return { name = player_name(), icon = looks.all[i] == nil and i or "" } end
  --- Their account's picture as text, if it's one of their own that no other PC has, or else nil. The others see it with ui.picture(text).
  local thumbs = {}
  M.picture = function()
    local i = account_portrait()
    if not own_portrait(i) then return nil end
    for _, s in ipairs(portraits()) do
      if s.name == i and alive(s) and s.texture then local id = s.texture:GetInstanceID() thumbs[id] = thumbs[id] or core.thumb(s.texture) return thumbs[id] end
    end
  end
  M.model = function() return current_portrait() end
  --- Nothing hurts you while this is on: no players, enemies, falls or poison. The bag still opens, unlike with p:god. The end of the script ends it.
  M.safe = function(on) pvp.safe = on == true end
  M.crouching = function() return body.down() end
  --- A real crouch: share is how tall you still are, 0.7 for instance. The hitbox gets shorter, the feet stay, and standing up waits for a free ceiling.
  local crouched = false
  M.crouch = function(on, share) crouched = on == true body.set(on, share) end
  --- Is the crouch key down? Everybody picks their own in Settings > Keys.
  M.crouch_key = function() local b = mods.get("lunacid.basics") return b ~= nil and b.crouch_held() == true end
  --- Is the reload key down? Also everybody's own, R at first.
  M.reload_key = function() local b = mods.get("lunacid.basics") if b and b.held then return b.held("Reload") == true end return keyheld("R") == true end
  --- Is a living player closer than that and within this many degrees of straight ahead?
  M.facing_player = function(distance, angle) return api.opponent_ahead(finite(distance, 5), finite(angle, 45)) end
  --- Tells the other scripts that somebody's hit sent you flying (on("knocked")).
  M.knocked = function() events.fire("combat.knocked") end
  --[[ Lends you gear: me.kit{ health, mana, infinite_mana, item_count, no_weapons = { ["RAPIER"] = true }, no_rings, no_items, lend }.
       Everything the game has except what's named there. lend = false: only the health and the mana, everybody carries what's theirs. me.kit() gives your own things back, and so does the end of the script. ]]
  M.kit = function(t) if type(t) == "table" then kit.lend(mine, t) else kit.take_back(mine) end end
  M.freeze = function(on) local p = P() if p then p.Freeze = on == true frozen = on == true end end
  -- ---- weapons a script plays itself
  --[[ me.claim({ "PHANTOM", "KNIFE" }, { fire = function(down) end, second = function(down) end })
       The game does nothing with these any more, you hear the mouse buttons instead. ]]
  M.claim = function(names, o)
    if type(names) ~= "table" or type(o) ~= "table" then error("me.claim({ names }, { fire = function(down) ... end, second = ... })", 2) end
    local function call(f) return type(f) == "function" and function(v) box:call(function() f(v) end) end or nil end
    hold.claim(mine, map(names, tostring), call(o.fire), call(o.second))
  end
  --- Is the weapon in my hands one that a script plays?
  --[[ One of the game's own weapons that shoots (a bow, the musket) takes exactly this much from another player, for somebody with 100
       health, and doesn't push: me.flat("PRIVATEER MUSKET", 65, "BULLET_CAST"). The last one is what the thing it shoots is called.
       Only the name: the way the game does it again. ]]
  M.flat = function(n, damage, shot)
    n = tostring(n):upper():sub(1, 40)
    if damage and (type(shot) ~= "string" or #shot < 3) then error("me.flat(weapon, damage, what its shot is called)", 2) end
    pvp.flat[n] = damage and { damage = clamp(finite(damage), 0, 1000), shot = shot } or nil
    flats[n] = true
  end
  M.claimed = function() return hold.claimed() ~= nil end
  local function own() hold.owner = mine end
  M.view = {
    --- Where the fist sits, seen from the eyes: metres to the right, up, ahead, and degrees. Only for claimed weapons with grip = true.
    pose = function(at, turn) own() hold.pose(V3(at), V3(turn)) end,
    --- Moves any weapon, also the game's, on top of what the game does with it. Around the hand. Nothing given: back to normal.
    turn = function(at, turn) own() if at == nil then hold.turn() else hold.turn(V3(at), V3(turn)) end end,
    --- A named piece of the model: moved, and turned around its own origin. Nothing given: back in place.
    part = function(n, at, turn) return hold.part(tostring(n), at and V3(at), turn and V3(turn)) end,
    left = function(at, turn) if at == nil then hold.left() else hold.left(V3(at), turn and V3(turn)) end end,
    --[[ The left hand by itself: { space, place, degrees }, space "gun": from where it holds the weapon, or "eye": seen from the eyes.
         With two of them and a number from 0 to 1 it's on the way from one to the other. Nothing: back on the weapon. ]]
    arm = function(a, b, k)
      own()
      local function spec(s) return s and { s[1] == "eye" and "eye" or "gun", V3(s[2]), s[3] and V3(s[3]) or vec() } or nil end
      hold.arm(spec(a), spec(b), clamp(finite(k), 0, 1))
    end,
    --- The right hand leaves the weapon this far. Nothing: it holds it again.
    right = function(at, turn) own() if at == nil then hold.right() else hold.right(V3(at), turn and V3(turn)) end end,
    --- How open the hands are: 0 a fist, 1 flat.
    open = function(r, l) own() hold.open(clamp(finite(r), 0, 1), clamp(finite(l), 0, 1)) end,
    --- A streak behind a point of the model (TIP), while it's on.
    trail = function(on, n, color, width) own() hold.trail(on == true, n and tostring(n) or nil, color and tostring(color) or nil, clamp(finite(width, 0.05), 0.001, 1)) end,
    --- Where the right index finger lies, seen from the fist: { x, y, z } in metres. Nothing: around the grip.
    trigger = function(at) own() hold.trigger(at and V3(at) or nil) end,
    show = function(on) own() hold.show(on ~= false) end,
    point = function(n) local v = n == "MUZZLE" and mybody.muzzle() or hold.point(tostring(n)) return v and out(v) end,
  }
  --[[ The look at a weapon is the player's own (Settings > Keys). me.busy(true), every frame: not now, it's reloading, say.
       me.inspecting(): are they looking at it? How it's shown: content.weapon(..., { inspect = "karambit" }), butterfly, gun or sword. ]]
  local function looks_at() local b = mods.get("lunacid.basics") return b and b.inspect end
  M.busy = function(on) local i = looks_at() if i then i.busy(on == true) end end
  --- With content.weapon(..., { inspect = { seconds = 4 } }) your script shows it itself: this says how many seconds they have been looking.
  M.inspecting = function() local i = looks_at() if not i or i.now() == nil then return false end return i.since and i.since() or true end
  --- 2.5 brings everything two and a half times closer. How fast the mouse is then is up to the player (Settings > Server settings).
  M.zoom = function(k) own() hold.zoom = clamp(finite(k, 1), 0.5, 20) end
  --- Turns the view, in degrees: recoil.
  M.kick = function(up, right) hold.kick(clamp(finite(up), -45, 45), clamp(finite(right), -45, 45)) end
  --- The arms of your body swing, for the others.
  M.swing = function() mybody.swing() if session.Online then session:Send("swing") end end
  --[[ One bullet or one stab: me.shoot{ weapon, dir, range, radius, tiers = { { 15, 156, 39, 33 }, ... }, back, monsters, element, quiet }
       tiers: up to this distance, damage to the head, the body, the legs, for somebody with 100 health. back = 2: twice from behind. quiet: sparks, but no sound, that's yours.
       Returns nil or { kind = "wall", "thing" or "player", pos, normal, distance, surface (the game's tag), material (stone, metal, wood, dirt, glass, water, flesh, cloth), player, zone, damage, back }. ]]
  M.shoot = function(o)
    if type(o) ~= "table" or type(o.tiers) ~= "table" or #o.tiers == 0 then error("me.shoot{ dir = ..., tiers = { { 50, head, body, legs } } }", 2) end
    local c = Camera.main
    if not c or not P() then return nil end
    local t = {}
    for i, x in ipairs(o.tiers) do if i <= 10 then t[i] = { finite(x[1], 1000), clamp(finite(x[2]), 0, 1000), clamp(finite(x[3]), 0, 1000), clamp(finite(x[4]), 0, 1000) } end end
    local r = pvp.shoot{ from = o.from and V3(o.from) or c.transform.position, dir = o.dir and V3(o.dir) or c.transform.forward, range = clamp(finite(o.range, 200), 0.1, 1000), radius = clamp(finite(o.radius), 0, 1), tiers = t,
      back = clamp(finite(o.back, 1), 0, 20), monsters = clamp(finite(o.monsters, 1), 0, 100), element = finite(o.element), quiet = o.quiet == true, weapon = tostring(o.weapon or "?"):sub(1, 40) }
    mybody.shot()
    if not r then return nil end
    return { kind = r.kind, pos = out(r.pos), normal = out(r.normal), distance = r.distance, surface = r.surface, material = r.material, player = r.player, zone = r.zone, damage = r.damage, back = r.back }
  end
  --- Are they looking at themselves from outside? That's their own choice, under Settings > Camera, unless me.camera says otherwise.
  M.third_person = function() return mybody.outside() end
  --- Decides it for them: me.camera{ view = "first", "left", "right" or "third" (either side), side = 0 to 1.2, height = 0 to 0.8 }. What's left out stays theirs, me.camera() gives it all back, and so does the end of the script.
  M.camera = function(t) ops.camera(type(t) == "table" and t or nil, mine) end
  --- Changes their inventory while this script runs: me.inventory{ weapons = 3, settings = false }: a third place for a weapon, and no settings page. What's left out is like in the game, me.inventory() gives it all back.
  M.inventory = function(t) ops.inventory(type(t) == "table" and { weapons = t.weapons, settings = t.settings } or nil, mine) end
  --- Three directions of your view: ahead, right and up.
  M.axes = function() local c = Camera.main if not c then return vec3(0, 0, 1), vec3(1), vec3(0, 1) end local t = c.transform return out(t.forward), out(t.right), out(t.up) end
  E.me = M
  E.players = function()
    local r = {}
    for id, p in each(session.Players) do
      local o = remotes[id]
      if id == session.MyId then r[#r + 1] = { id = id, name = player_name(), level = here_name(), pos = M.pos(), health = M.max_health() > 0 and M.health() / M.max_health() or 0, me = true, here = true, voice = voice.state(id) }
      else r[#r + 1] = { id = id, name = p.Name, level = p.Scene, pos = o and out(o.pos) or vec3(), health = o and o.health or 0, me = false, here = o ~= nil and o:here(), grounded = o ~= nil and o.grounded == true, crouching = o ~= nil and o.crouched == true, voice = voice.state(id) } end
    end
    return r
  end
  local typing = ui.typing
  E.keydown = function(k) return keydown(tostring(k)) end
  E.keyheld = function(k) return keyheld(tostring(k)) end
  --[[ A key that shows up in everybody's Settings > Server settings, where they can put it somewhere else:
         keybind{ id = "board", name = "Scoreboard", key = "TAB", override = true, help = "Hold it", down = function() ... end, up = function() ... end }
       override: while they play here, that key does nothing else of theirs. It never fires while they type or have a menu open. ]]
  E.keybind = function(o)
    if type(o) ~= "table" or type(o.name) ~= "string" then error("keybind{ name = ..., key = ..., down = function() ... end }", 2) end
    local b = mods.get("lunacid.basics")
    local k = b and b.server_keys
    if not k then return { remove = function() end, key = function() return "" end } end
    local id = name .. "/" .. tostring(o.id or o.name):lower():gsub("[^%w_%-]", "_"):sub(1, 40)
    local function call(f) if type(f) ~= "function" then return nil end return function() box:call(f) end end
    if o.key and k.path(o.key) == "" then print(name .. ": there is no key " .. tostring(o.key) .. " a server could have") end
    if not k.add(id, { name = o.name, key = o.key, override = o.override, help = o.help, down = call(o.down), up = call(o.up) }) then error("that's too many keys", 2) end
    box:own(function() core.undo(function() k.remove(id) end) end)
    return { remove = function() k.remove(id) end }
  end

  --[[ Somebody in the game says something else on this server.
         talk("SHERYL", { level = "HUB_01", open = function() ... end })                              no conversation at all, this happens instead
         talk("ETNA", { level = "HUB_01", text = "Hello", yes = "Go", no = "Stay", answer = function(yes) ... end })   the game's own window with this text and
       two answers, or up to twelve: { choices = { "North", "South", "Stay" }, answer = function(n) ... end }, closing the window is the last one. name = "..." for another name over it. who: part of the name the game has for them. ]]
  E.talk = function(who, o)
    if type(o) ~= "table" or type(o.open) ~= "function" and type(o.answer) ~= "function" then error("talk(who, { open = function() ... end }) or { text, yes, no, answer = function(yes) ... end }", 2) end
    local function call(f) if type(f) ~= "function" then return nil end return function(v) box:call(function() f(v) end) end end
    local function text(v, d) return v ~= nil and ui.plain(tostring(v):sub(1, 600)) or d end
    local stop, choices = nil, nil
    if type(o.choices) == "table" and #o.choices > 0 then choices = {} for i = 1, math.min(#o.choices, 12) do choices[i] = text(o.choices[i], "...") end end
    box:own(function() stop = core.talk{ choices = choices, who = tostring(who), level = o.level and tostring(o.level) or nil, name = text(o.name), text = text(o.text, "..."), yes = text(o.yes, "Yes"), no = text(o.no, "No"), open = call(o.open), answer = call(o.answer) } end)
    return { remove = function() stop() end }
  end

  -- ---- menus and things on screen
  local real
  local G = {}
  local function inward(v)                                                 -- handles become pictures, functions get our page instead of the real one
    if type(v) == "table" then
      if images[v] then return images[v] end
      local r = {} for k, x in next, v do if images[x] then r[k] = images[x] elseif type(x) == "function" then r[k] = nil else r[k] = type(x) == "table" and inward(x) or x end end
      return r
    elseif type(v) == "function" then
      return function(...) local t, n = { ... }, select("#", ...) for i = 1, n do if t[i] == real then t[i] = G end end return v(unpack(t, 1, n)) end
    end
    return v
  end
  local function outward(v, ...)
    local function one(x) local t = type(x) if t == "userdata" then if typeof(x) == "Color" then return { r = x.r, g = x.g, b = x.b, a = x.a } end return nil elseif t == "table" or t == "function" then return nil end return x end
    if select("#", ...) == 0 then return one(v) end
    local t, n = { v, ... }, select("#", ...) + 1
    for i = 1, n do t[i] = one(t[i]) end
    return unpack(t, 1, n)
  end
  for n in ("text note title space line button tabs toggle choice slider input row card scroll item picture grid colors picker disabled tip place width rect write image spin alpha"):gmatch("%S+") do
    G[n] = function(_, ...)
      if not real then error("only while a menu or hud is being drawn", 2) end
      local t, c = { ... }, select("#", ...)
      for i = 1, c do t[i] = inward(t[i]) end
      return outward(real[n](real, unpack(t, 1, c)))
    end
  end
  -- The same without the detour through Lua, where the core can. Not "colors": it hands out one of Unity's.
  if core.page then core.page(G, images, { "text", "note", "title", "space", "line", "button", "tabs", "toggle", "choice", "slider", "input", "row", "card", "scroll", "item", "picture", "grid", "picker", "disabled", "tip", "place", "width", "rect", "write", "image", "spin", "alpha" }) end
  local function drawer(f) return function(g, ...) local before = real real = g local ok, e = pcall(f, G, ...) real = before if not ok then error(e, 0) end end end
  local windows, free_mouse = 0, false
  E.ui = {
    window = function(o)
      windows = windows + 1
      if windows > 10 then error("ten menus are enough", 2) end
      local w = ui.window{ id = "server." .. name .. "." .. windows, title = tostring(o.title or name), subtitle = "from the server", width = clamp(finite(o.width, 430), 200, 900), side = o.side == "right" and "right" or o.side == "center" and "center" or "left",
        key = type(o.key) == "string" and not o.key:find("^F[168]$") and o.key ~= "F10" and o.key or nil, background = images[o.background], draw = drawer(fn(o.draw)), toggled = type(o.toggled) == "function" and function(on) o.toggled(on) end or nil }
      return { open = function() if not w.Open then w:toggle() end end, close = function() w:close() end, toggle = function() w:toggle() end, is_open = function() return w.Open end }
    end,
    hud = function(f) return handle(ui.hud(drawer(fn(f)))) end,
    toast = function(s, c) ui.toast(tostring(s):sub(1, 200), { color = type(c) == "string" and c or nil }) end,
    image = function(p) local h = {} images[h] = assets.texture(file(p, "png", "jpg"), true) return h end,
    --- A picture somebody's game sent as text (me.picture), or nil if it isn't one.
    picture = function(s) local t = core.unthumb(tostring(s)) if not t then return nil end box:own(function() core.undo(function() if alive(t) then Object.Destroy(t) end end) end) local h = {} images[h] = t return h end,
    --- The little symbol of somebody's voice, and its colour: ui.voice(id). players() has it as .voice: "speaking", "idle", "none" (no microphone) or "muted".
    voice = function(id) local s = voice.state(tonumber(id) or -1) local t, c = voice.icon(s) for h, x in pairs(images) do if x == t then return h, c, s end end local h = {} images[h] = t return h, c, s end,
    typing = function() return typing() end,
    --- The mouse is free while this is on, without a menu. Walking goes on, looking and hitting wait.
    mouse = function(on) free_mouse = on == true ui.free_mouse(free_mouse) end,
    --- The hit marker of everybody's own crosshair.
    marker = function(crit, strong) local b = mods.get("lunacid.basics") if b then b.marker(crit == true, strong == true) end end,
    --- What somebody wants to see: ui.shows("sprint")
    shows = function(what) local b = mods.get("lunacid.basics") return b == nil or b.screen[tostring(what)] ~= false end,
  }

  -- ---- the files that came along
  --- files("maps/") -> every path that starts with that
  E.files = function(from) from = tostring(from or "") return filter(keys(files), function(p) return p:sub(1, #from) == from end) end
  --- The text of a .txt, .json or .lua among them, or nil if there's no such file.
  E.read = function(p) p = tostring(p) if not files[p] then return nil end return core.read(file(p, "txt", "json", "lua")) end

  -- ---- things in the level. They're only on this screen; every player's script makes its own.
  local function place(go, solid)
    made = made + 1
    if made > MAX_OBJECTS then Object.Destroy(go) error("more than " .. MAX_OBJECTS .. " things", 3) end
    if solid == false then for _, c in ipairs(components(go, Collider)) do Object.DestroyImmediate(c) end end
    local h = {}
    objects[h] = go
    h.remove = function() if objects[h] then if alive(go) then Object.Destroy(go) end objects[h] = nil made = made - 1 end end
    h.alive = function() return alive(go) end
    h.move = function(v) if alive(go) then go.transform.position = V3(v) end end
    h.turn = function(x, y, z) if alive(go) then go.transform.rotation = Quaternion.Euler(finite(x), finite(y), finite(z)) end end
    --- Points its front in a direction.
    h.face = function(v) v = V3(v) if alive(go) and v.sqrMagnitude > 0.0001 then go.transform.rotation = Quaternion.LookRotation(v) end end
    h.size = function(v) if alive(go) then go.transform.localScale = type(v) == "number" and Vector3.one * finite(v) or V3(v) end end
    h.pos = function() return alive(go) and out(go.transform.position) or vec3() end
    h.color = function(c) if alive(go) then for _, r in ipairs(components(go, Renderer)) do r.material.color = tostring(c) end end end
    return h
  end
  local function shape(kind) return function(o)
    local go = GameObject.CreatePrimitive(kind)
    go.name = "Server " .. kind
    go.transform.position = V3(o.at) go.transform.localScale = type(o.size) == "number" and Vector3.one * finite(o.size) or o.size and V3(o.size) or Vector3.one
    if o.rotation then go.transform.rotation = Quaternion.Euler(V3(o.rotation)) end
    local m = Material(Shader.Find("Legacy Shaders/Diffuse") or Shader.Find("Standard") or go:GetComponent(Renderer).sharedMaterial.shader)
    m.color = type(o.color) == "string" and o.color or "#ffffff"
    if images[o.image] then m.mainTexture = images[o.image] end
    go:GetComponent(Renderer).sharedMaterial = m
    return place(go, o.solid)
  end end
  --- materials = { floor = { gloss = 0.9 }, lamp = { glow = "#FF8040", strength = 2 } }: by a word in the names of the model's materials
  local function dress(go, t)
    if type(t) ~= "table" then return end
    for word, o in pairs(t) do
      if type(o) == "table" then
        local n = core.dress(go, tostring(word), { metal = tonumber(o.metal), gloss = tonumber(o.gloss), reflect = tonumber(o.reflect), pulse = tonumber(o.pulse), glass = tonumber(o.glass), strength = tonumber(o.strength), glow = type(o.glow) == "string" and o.glow or nil })
        if n == 0 then print("materials: nothing in the model is called " .. tostring(word)) end
      end
    end
  end
  E.world = {
    box = shape("Cube"), ball = shape("Sphere"), pillar = shape("Cylinder"),
    model = function(o)
      local go = Object.Instantiate(assets.model(file(o.file, "glb")), V3(o.at), Quaternion.Euler(V3(o.rotation)))
      if o.scale then go.transform.localScale = go.transform.localScale * clamp(finite(o.scale, 1), 0.001, 1000) end
      if o.solid ~= false then for _, f in ipairs(components(go, MeshFilter)) do if f.sharedMesh then f.gameObject:AddComponent(MeshCollider).sharedMesh = f.sharedMesh end end end
      dress(go, o.materials)
      return place(go)
    end,
    light = function(o) local go = GameObject("Server light") go.transform.position = V3(o.at) local l = go:AddComponent(Light) l.color = type(o.color) == "string" and o.color or "#FFD9A0" l.range = clamp(finite(o.range, 10), 0, 200) l.intensity = clamp(finite(o.intensity, 1.4), 0, 20) local h = place(go) h.glow = function(k) if alive(l) then l.intensity = clamp(finite(k), 0, 20) end end return h end,
    zone = function(o)
      local at, size, inside = V3(o.at), V3(o.size, Vector3.one * 2), false
      local t = every(0.1, function()
        local p = P()
        local d = p and p.transform.position - at
        local now = d ~= nil and math.abs(d.x) <= size.x / 2 and math.abs(d.y) <= size.y / 2 and math.abs(d.z) <= size.z / 2
        if now ~= inside then inside = now local f = now and o.enter or not now and o.leave if type(f) == "function" then f() end end
      end, true)
      return { remove = function() t.remove() end, inside = function() return inside end }
    end,
    --- o = { pitch = 1, far = 40 }: how high, and how many metres away it can still be heard
    sound = function(p, at, volume, o)
      local a = assets.play(file(p, "wav", "ogg", "mp3"), at and V3(at) or nil, clamp(finite(volume, 1), 0, 1), type(o) == "table" and o.far and clamp(finite(o.far, 40), 1, 500) or nil)
      if type(o) == "table" and o.pitch then a.pitch = clamp(finite(o.pitch, 1), 0.1, 3) end
      local clip = a.clip
      return { stop = function() if alive(a) and a.clip == clip and a.isPlaying then a:Stop() end end }
    end,
    --- Somebody else fired: their arms jump, and this is where their barrel ends. nil if they aren't here.
    shot = function(id) local r = remotes[id] if r and r:here() and alive(r.body) then return out(r:shot()) end end,
    --- Takes something of the game's level away while you're in it: world.hide("LEVEL/Props/CRYSTAL"). Ask again on("level"). remove() and the end of the script bring it back.
    hide = function(path)
      path = tostring(path)
      if not path:find("^LEVEL/") then error("only things of the level, LEVEL/...", 2) end
      local go = GameObject.Find(path)
      if not go then return nil end
      local function back() if alive(go) then go:SetActive(true) end end
      go:SetActive(false)
      box:own(function() core.undo(back) end)
      return { remove = back }
    end,
    effect = function(path, at)
      path = tostring(path)
      if not path:find("^EFFECTS/[%w_ ]+$") and not path:find("^IMPACTS/[%w_ ]+$") then error("only EFFECTS/ and IMPACTS/", 2) end
      pvp.effect(path, V3(at), 5)
    end,
    --- What's in the way: { pos, normal, distance, surface, player, follow() }, or nil. options: radius, solid = true (no players or enemies).
    --- follow() is where that spot is now, for things that move. nil once it's gone.
    ray = function(from, dir, distance, o)
      o = type(o) == "table" and o or {}
      local mask, far = o.solid and SOLID or -1029, clamp(finite(distance, 100), 0, 1000)
      local ok, hit
      if o.radius then ok, hit = Physics.SphereCast(V3(from), clamp(finite(o.radius), 0.01, 5), V3(dir), far, mask, "Ignore") else ok, hit = Physics.Raycast(V3(from), V3(dir), far, mask, "Ignore") end
      if not ok then return nil end
      local hold = hit.collider.transform
      local at = hold:InverseTransformPoint(hit.point)
      return { pos = out(hit.point), normal = out(hit.normal), distance = hit.distance, surface = hit.collider.tag, player = pvp.hitboxes[hit.collider.gameObject:GetInstanceID()] or nil,
        follow = function() if alive(hold) and hold.gameObject.activeInHierarchy then return out(hold:TransformPoint(at)) end end }
    end,
    --- A line through points: world.line{ width, color, image }, then line.set{ vec, vec, ... }
    line = function(o)
      local go = GameObject("Server line")
      local l = go:AddComponent(LineRenderer)
      l.sharedMaterial = Material(Shader.Find("Sprites/Default") or Shader.Find("UI/Default"))
      if images[o.image] then images[o.image].wrapMode = "Repeat" l.sharedMaterial.mainTexture = images[o.image] l.textureMode = "Tile" end
      l.material.color = type(o.color) == "string" and o.color or "#ffffff"
      l.widthMultiplier = clamp(finite(o.width, 0.05), 0.001, 10) l.numCapVertices = 1 l.useWorldSpace = true l.shadowCastingMode = "Off" l.positionCount = 0
      local h, n = place(go), 0
      h.set = function(points)
        if not alive(l) or type(points) ~= "table" then return end
        local m = math.min(#points, 200)
        if m ~= n then n = m l.positionCount = m end
        for i = 1, m do l:SetPosition(i - 1, V3(points[i])) end
      end
      return h
    end,
    --- The sound one of the game's weapons makes when it's used.
    weapon_sound = function(name, at, pitch)
      local w = Resources.Load("WEPS/" .. tostring(name):gsub("[^%w' ]", ""))
      w = w and w:GetComponent(Weapon_scr)
      local clip = w and w.Swing_snds and w.Swing_snds.Length > 0 and w.Swing_snds[0]
      if clip then assets.play(clip, V3(at)).pitch = clamp(finite(pitch, 1), 0.1, 3) end
    end,
    screen = function(at) local p = P() local c = p and p.CAM1 if not c then return nil end local v = c:WorldToViewportPoint(V3(at)) if v.z < 0.1 then return nil end local w, h = ui.size() return v.x * w, (1 - v.y) * h end,
  }

  -- ---- new weapons, rings, items, materials, maps and characters. They exist as long as you're on this server.
  local content_ = {}
  local FILES = { icon = 1, texture = 1 }
  local function described(def)
    local r = {}
    for k, v in next, def do
      local t = type(v)
      if type(k) ~= "string" or k == "make" or k == "setup" then -- those would hand out real objects
      elseif FILES[k] then r[k] = file(v, "png", "jpg")
      elseif k == "model" then
        r.model = type(v) == "table" and { file = file(v.file, "glb"), position = V3(v.position), rotation = V3(v.rotation), scale = finite(v.scale, 1), grip = v.grip == true } or file(v, "glb")
      elseif k == "left_hand" then if t == "table" then r.left_hand = { position = V3(v.position), rotation = V3(v.rotation), model = v.model and file(v.model, "glb") or nil, at = V3(v.at), turn = V3(v.turn), scale = finite(v.scale, 1), link = v.link and file(v.link, "glb") or nil, links = clamp(finite(v.links, 20), 1, 40) } end
      elseif k == "inspect" and t == "table" then r.inspect = { seconds = clamp(finite(v.seconds, 3), 0.2, 30) }
        local h = v.hold
        if type(h) == "table" then r.inspect.hold = { finite(h[1], 0), finite(h[2], 0), rock = h.rock == true } end
      elseif k == "recipe" and t == "table" then r.recipe = { v[1], v[2], v[3] }
      elseif k == "use" and t == "function" then r.use = function() return v() == true end
      elseif t == "number" or t == "string" or t == "boolean" then r[k] = v end
    end
    return r
  end
  for _, kind in ipairs{ "weapon", "ring", "item", "material" } do
    content_[kind] = function(key, def) if type(def) ~= "table" then error("content." .. kind .. "(name, { ... })", 2) end local d = described(def) d.replace = true if kind == "item" and not d.base then d.blank = true end content[kind](tostring(key), d) events.fire("content.changed") end
  end
  --- Changes one of the game's own: content.edit("weapon", "RAPIER", { damage = 40 })
  content_.edit = function(kind, key, def) if not contains({ "weapon", "ring", "item" }, kind) then error("weapon, ring or item", 2) end content.edit(kind, tostring(key), described(def)) end
  --- Any text of the game by its term, also on the signs and stones ("Lore/BOOK1") of the level you're in already.
  content_.text = function(term, text)
    term, text = tostring(term), tostring(text)
    content.text(term, text)
    if term:find("^Lore/BOOK%d+$") then for _, l in each(Resources.FindObjectsOfTypeAll(LoreBlock)) do if term == "Lore/BOOK" .. l.which then l.test_string = text end end end
  end
  --- Every name of a kind, the game's and the new ones.
  content_.names = function(kind)
    if kit.lists[kind] then return copy(kit.lists[kind]()) end
    return copy(content.names(contains({ "weapon", "ring", "item", "material" }, kind) and kind or "weapon"))
  end
  --- Everybody there is to be, the game's and the new ones: { { name, image, new }, ... }. image is for g:picture and g:image.
  content_.portraits = function()
    local r = {}
    for i, s in ipairs(portraits()) do local h = {} images[h] = s.texture r[i] = { name = s.name, image = h, new = looks.all[s.name] ~= nil } end
    return r
  end
  content_.character = function(n, o)
    if type(o) == "string" then o = { portrait = o } end
    looks.add(tostring(n), { portrait = o.portrait and file(o.portrait, "png", "jpg") or not o.model and error("a character needs a portrait or a model", 2) or nil, model = o.model and file(o.model, "glb") or nil, scale = clamp(finite(o.scale, 1), 0.05, 20), turn = finite(o.turn), arms = clamp(finite(o.arms, 1), 0.2, 3) })
  end
  local function options(o)                                                 -- for things put into a map
    local r = {}
    for k, v in next, type(o) == "table" and o or {} do
      if k == "texture" or k == "floor" then r[k] = file(v, "png", "jpg") elseif k == "rotation" then r[k] = V3(v)
      elseif k == "tile" and type(v) == "table" then r[k] = { finite(v[1], 1), finite(v[2] or v[1], 1) }
      elseif k == "doors" and type(v) == "table" then r[k] = { north = v.north, south = v.south, east = v.east, west = v.west }
      elseif type(v) == "number" or type(v) == "string" or type(v) == "boolean" then r[k] = v end
    end
    return r
  end
  local function map_page(m)                                                -- the map object, with nothing real in it
    local P, things = {}, {}
    local function known(go) if go == nil then return nil end local h = place(go) things[h] = go return h end
    for _, n in ipairs{ "box", "ball", "pillar", "room" } do P[n] = function(_, at, size, o) return known(m[n](m, V3(at), type(size) == "number" and finite(size) or V3(size, Vector3.one), options(o))) end end
    P.ramp = function(_, a, b, w, o) return known(m:ramp(V3(a), V3(b), finite(w, 2), options(o))) end
    P.model = function(_, f, at, o) return known(m:model(file(f, "glb"), V3(at), options(o))) end
    --- One of the game's things by its path, like "ENEMIES/SNAIL", or something from borrow.
    P.put = function(_, what, at, o) what = tostring(what) if not maps.borrowed[what] and not what:find("^%u+/[%w_ %-]+$") then error("map:put takes a path like \"ENEMIES/SNAIL\"", 2) end return known(m:put(what, V3(at), options(o))) end
    P.light = function(_, at, o) return known(m:light(V3(at), options(o))) end
    P.sun = function(_, r, o) return known(m:sun(V3(r), options(o))) end
    P.zone = function(_, at, size, enter, leave_) return known(m:zone(V3(at), V3(size), type(enter) == "function" and function() enter() end or nil, type(leave_) == "function" and function() leave_() end or nil)) end
    P.exit = function(_, at, size, level, to, yaw) return known(m:exit(V3(at), V3(size), tostring(level), to and V3(to) or nil, yaw and finite(yaw) or nil)) end
    P.use = function(_, h, text, f) if things[h] and type(f) == "function" then m:use(things[h], tostring(text), function() f() end) end return h end
    P.drop = function(_, kind, n, at) return known(m:drop(kind, tostring(n), V3(at))) end
    return P
  end
  --- content.map("Arena", { model = "maps/arena.glb", spawn = vec(0, 1, 0), sky = "#101018", fog = { "#101018", 10, 80 }, build = function(map) ... end })
  content_.map = function(n, def)
    local x = { spawn = V3(def.spawn, vec(0, 1, 0)), yaw = finite(def.yaw), base = type(def.base) == "string" and def.base or nil, sky = type(def.sky) == "string" and def.sky or nil, light = type(def.light) == "string" and def.light or nil }
    if def.fog == false then x.fog = false elseif type(def.fog) == "table" then x.fog = { tostring(def.fog[1] or "#0A0B12"), finite(def.fog[2], 10), finite(def.fog[3], 80) } end
    -- Things with these names in the model mean something: SPAWN is where people start (several are taken in turn), LIGHT shines,
    -- NOSOLID can be walked through, HIDDEN is solid but can't be seen. "EXIT HUB_01" leads somewhere, "ITEM Bomb", "WEAPON RAPIER"
    -- and "RING ICE SPEAR" lie there to be picked up.
    local function plain_name(s) return trim((s:gsub("%.%d+$", ""))) end          -- Blender calls the second one SPAWN.001
    local function marks(m, go)
      local spawns = {}
      for _, t in ipairs(components(go, Transform)) do
        local n_ = t.name:upper()
        if n_:find("^SPAWN") then spawns[#spawns + 1] = t
        elseif n_:find("^LIGHT") then m:light(t.position, { range = 14 * math.max(0.1, t.lossyScale.x), color = n_:match("#%x%x%x%x%x%x") or nil })
        elseif n_:find("^NOSOLID") then for _, c in ipairs(components(t, Collider)) do Object.DestroyImmediate(c) end
        elseif n_:find("^EXIT ") then
          local r = t:GetComponent(MeshRenderer)
          local size = r and r.bounds.size or t.lossyScale * 2
          local where = r and r.bounds.center or t.position
          for _, x in ipairs(components(t, Collider)) do Object.DestroyImmediate(x) end
          if r then r.enabled = false end
          m:exit(where, vec(math.max(size.x, 1), math.max(size.y, 2), math.max(size.z, 1)), plain_name(t.name):sub(6))
        elseif n_:find("^ITEM ") or n_:find("^WEAPON ") or n_:find("^RING ") then
          local kind = n_:match("^%a+"):lower()
          local what = plain_name(t.name):sub(#kind + 2)
          for _, x in ipairs(components(t, Collider)) do Object.DestroyImmediate(x) end
          local r = t:GetComponent(MeshRenderer)
          if r then r.enabled = false end
          m:drop(kind, kind == "item" and what or what:upper(), t.position + vec(0, 0.5, 0))
        elseif n_:find("^HIDDEN") then for _, r in ipairs(components(t, MeshRenderer)) do r.enabled = false end end
      end
      if #spawns == 0 or def.spawn then return end
      local t = spawns[(session.MyId - 1) % #spawns + 1]
      local old, p = x.spawn, m.player
      x.spawn, x.yaw = t.position + vec(0, 1, 0), t.eulerAngles.y
      if (p.transform.position - old).magnitude < 0.5 then
        p.transform.position = x.spawn p.ROT = vec(0, x.yaw, 0)
        for _, i in ipairs(components(p, InterpolationObjectController)) do i:ResetTransforms() end
      end
    end
    if def.music then x.music = file(def.music, "wav", "ogg", "mp3") end
    if type(def.borrow) == "table" then x.borrow = plain(def.borrow) end
    local model = def.model and file(def.model, "glb")
    local page
    x.build = function(m)
      page = map_page(m)
      if model then
        local go = m:model(model, Vector3.zero, { scale = def.scale and finite(def.scale, 1) or nil })
        marks(m, go)
        dress(go, def.materials)
        local ok, was, now = pcall(core.weld, go, 32)
        if not ok then print("The map " .. tostring(n) .. " is drawn piece by piece: " .. tostring(was)) elseif was ~= now then print(tostring(n) .. ": " .. was .. " pieces drawn as " .. now) end
      end
      if type(def.build) == "function" then box:call(function() def.build(page) end) end
    end
    if type(def.started) == "function" then x.started = function() def.started(page) end end
    if type(def.update) == "function" then x.update = function(_, dt) def.update(page, dt) end end
    if maps.all[tostring(n)] then error("there is a map called " .. tostring(n) .. " already", 2) end
    maps.add(tostring(n), x)
  end
  E.content = content_

  -- ---- everything that happens in the game. An answer (false, or a number where the game takes one) goes back to it.
  local placed = {}
  local function flat(x)
    local t = type(x)
    if t == "number" or t == "string" or t == "boolean" or t == "nil" then return x end
    if t ~= "userdata" then return nil end
    local k = typeof(x)
    if k == "Vector3" then return out(x) end
    if (is(x, Component) or is(x, GameObject)) and alive(x) then return { name = trim((x.name:gsub("%(Clone%)", ""))), at = out(x.transform.position) } end
    return nil
  end
  local function answer(a) if type(a) == "boolean" or type(a) == "number" then return a end end
  local known_events = {}
  for _, n in ipairs(events.known()) do known_events[n] = true end
  for _, n in ipairs{ "update", "gui", "lateUpdate", "fixedUpdate", "modsLoaded", "sceneLoaded", "sceneUnloaded", "saving", "loaded", "quit" } do known_events[n] = nil end
  local plain_on = E.on
  E.on = function(event, f)
    event = tostring(event)
    if known_events[event] and not placed[event] then
      placed[event] = true
      box:own(function() events.on(event, function(...)
        local t = table.pack(...)
        for i = 1, t.n do t[i] = flat(t[i]) end
        return answer(fire(event, unpack(t, 1, t.n)))
      end) end)
    end
    -- every physics step, before the game moves you. false means: I've done it myself this time.
    if event == "move" and not placed.move then
      placed.move = true
      box:own(function() hook.before("Player_Control_scr", "PLMOVE", function(p) if p == P() and p.BODY and fire("move", Time.fixedDeltaTime) == false then return false end end, -1000) end)
    end
    return plain_on(event, f)
  end
  --- Any function of the game, before it runs: on_call("Door_scr.ACT", function(object, args) ... end). false stops it.
  E.on_call = function(what, f)
    local class, method = tostring(what):match("^([%w_]+)%.([%w_]+)$")
    if not class or not core.of_game(class) then error("on_call(\"Class.Function\", f), with a class of the game", 2) end
    fn(f)
    local h
    box:own(function() h = hook.before(class, method, function(self, call)
      local args = {}
      for i = 1, 8 do local ok, v = pcall(function() return call[i] end) if not ok then break end args[i] = flat(v) end
      if f(self and flat(self) or nil, args) == false then return false end
    end) end)
    return handle(h)
  end

  --[[ This script does the fighting: fight{ attack(victim, hit), accept(attacker, hit), push(hit), landed(victim, flags), block(), delay() }
       hit = { damage, element, flags, away, look }. flags: 4 = melee, 1 = crit, the rest up to 127 is yours and comes back in landed.
       attack and accept may change the damage and return false. ]]
  local fighting
  E.fight = function(t)
    if type(t) ~= "table" then error("fight{ attack = function(victim, hit) ... end, ... }", 2) end
    local function ask(what, ...) local f, a, n = t[what], { ... }, select("#", ...) if type(f) ~= "function" then return nil end local r = box:call(function() return f(unpack(a, 1, n)) end) if r == nil then return nil end return r end
    local function page(s) return { damage = s.damage, element = s.element, flags = s.flags, away = out(s.away), look = out(s.look), weapon = s.weapon ~= "" and s.weapon or nil, zone = ({ "head", "body", "legs" })[s.zone or 0] } end
    local function both_ways(what, id, s)
      local h = page(s)
      local r = ask(what, id, h)
      s.damage, s.flags = clamp(finite(h.damage), 0, 1e5), bit32.band(math.floor(math.abs(finite(h.flags))), 127)
      if r == false then return false end
    end
    fighting = {
      attack = function(id, s) return both_ways("attack", id, s) end,
      accept = function(id, s) return both_ways("accept", id, s) end,
      push = function(s) ask("push", page(s)) end,
      landed = function(id, flags) ask("landed", id, flags) end,
      block = function() return clamp(finite(ask("block"), 0.5), 0, 1) end,
      delay = function() return clamp(finite(ask("delay"), 0.5), 0, 10) end,
    }
    api.combat = fighting
  end
  wild(E, box, name, out, V3, finite, fn, handle)

  -- what the rest of the mod does, passed on
  box:own(function()
    events.on("update", function(dt) if listeners.update then fire("update", dt) end end)
    events.on("playerJump", function() if listeners.jump then return answer(fire("jump")) end end)
    events.on("playerReady", function() fire("level", here_name()) end)
    events.on("together.respawned", function() fire("respawn") end)
    events.on("combat.knocked", function() fire("knocked") end)
    events.on("together.hit", function(from, s, died) fire("hit", from, s.damage, died, s.weapon ~= "" and s.weapon or nil, ({ "head", "body", "legs" })[s.zone or 0]) end)
    events.on("together.landed", function(who, weapon, zone, killed) fire("landed", who, weapon, zone, killed) end)
    events.on("sceneLoaded", function(_, _, additive) if not additive then for h in pairs(objects) do objects[h] = nil end made = 0 end end, -3000)
    core.undo(function()
      for _, go in pairs(objects) do if alive(go) then Object.Destroy(go) end end
      ops.forget(mine) kit.take_back(mine) hold.release(mine)
      for n in pairs(flats) do pvp.flat[n] = nil end
      if crouched then body.set(false) end
      pvp.safe = false
      if free_mouse then ui.free_mouse(false) end
      if fighting and api.combat == fighting then api.combat = nil end
      local p = P()
      if p and frozen then p.Freeze = false end
    end)
  end)

  local function received(v) if type(v) ~= "table" then return v end local r = {} for k, x in next, v do r[k] = received(x) end if type(r.x) == "number" and type(r.y) == "number" and type(r.z) == "number" then setmetatable(r, V) end return r end
  return { run = function(source, chunk) return box:run(source, "server/" .. name .. "/" .. chunk) end, fire = function(event, args) box:call(function() local n = 0 for k in pairs(args) do if type(k) == "number" and k > n then n = k end end for i = 1, n do args[i] = received(args[i]) end fire(event, unpack(args, 1, n)) end) end, stop = function() box:stop() end, stopped = function() return box.Stopped end }
end

return fence
