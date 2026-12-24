--[[ Getting into a server, and out of it again.

     connecting -> loading files and scripts -> "ready" -> the server says where we start -> the level loads -> playing

     Nobody walks around in a save of their own before that. The character comes along, the place is the server's. ]]
local join = { stage = nil, slot = 0, admin = false, home = nil }
local mode, ready_sent, told_saving, own_name, own_world
local waited = 0                   -- how long the level has been loading

local function menu_scene() return game.scene() == "MainMenu" end

-- ---------------------------------------------------------------- characters

local NUMBERS = { "PLAYER_ART", "PLAYER_LVL", "PLAYER_STR", "PLAYER_DEF", "PLAYER_SPD", "PLAYER_DEX", "PLAYER_INT", "PLAYER_RES", "PLAYER_H", "PLAYER_B", "PLAYER_M", "PLAYER_L", "XP", "GOLD", "HP_BOOST", "MP_BOOST", "ITM_SLOTT", "WEP_SLOTT", "DLC_LVL" }
local TEXTS = { "PLAYER_NAME", "PLAYER_CLASS", "PLAYER_NOUN", "WEP1", "WEP2", "WEP3", "MAG1", "MAG2", "ITEM1", "ITEM2", "ITEM3", "ITEM4", "ITEM5" }
for i = 0, 24 do TEXTS[#TEXTS + 1] = "ZONE_" .. i end
local BAGS = { "WEPS", "SPELLS", "ITEMS", "MATER" }
local EXISTS = { WEPS = "WEPS/", SPELLS = "MAGIC/", ITEMS = "ITEMS/" }

--- PlayerData as plain values, for the server to keep.
function join.pack(d)
  local t = { bags = {} }
  for _, k in ipairs(NUMBERS) do t[k] = d[k] end
  for _, k in ipairs(TEXTS) do t[k] = d[k] or "" end
  for _, k in ipairs(BAGS) do local r = {} for _, s in each(d[k]) do if s and s ~= "" then r[#r + 1] = s end end t.bags[k] = r end
  return t
end

--- Is it something this game can make? What can't be loaded would stop it from starting.
local function known(bag, s) return not EXISTS[bag] or StaticFuncs.IS_NULL(s) or Resources.Load(EXISTS[bag] .. game.bare(s)) ~= nil end

local function unpack_into(d, t)
  for _, k in ipairs(NUMBERS) do if type(t[k]) == "number" then d[k] = t[k] end end
  for _, k in ipairs(TEXTS) do if type(t[k]) == "string" then d[k] = t[k] end end
  for _, k in ipairs(BAGS) do
    local bag, at = array("String", 128), 0
    for _, s in ipairs(type(t.bags) == "table" and t.bags[k] or {}) do if at < 128 and type(s) == "string" and known(k, s) then bag[at] = s at = at + 1 end end
    if k ~= "MATER" and at == 0 then bag[0] = k == "ITEMS" and "EMPTY0" or "EMPTY" end
    d[k] = bag
  end
  for _, k in ipairs{ "WEP1", "WEP2", "WEP3" } do if not known("WEPS", d[k]) then d[k] = "" end end
  for _, k in ipairs{ "MAG1", "MAG2" } do if not known("SPELLS", d[k]) then d[k] = "" end end
end

--- Somebody new, with what the server gives beginners.
local function fresh(s)
  s = type(s) == "table" and s or {}
  local d = Save.ResetData()
  local function n(k, or_) return clamp(math.floor(tonumber(s[k]) or or_), 1, 999) end
  d.PLAYER_CLASS = type(s.class) == "string" and s.class or "Thief" d.PLAYER_NOUN = "they"
  d.PLAYER_LVL, d.PLAYER_STR, d.PLAYER_DEF, d.PLAYER_SPD = n("level", 5), n("strength", 10), n("defense", 10), n("speed", 10)
  d.PLAYER_DEX, d.PLAYER_INT, d.PLAYER_RES = n("dexterity", 10), n("intelligence", 10), n("resistance", 10)
  d.GOLD = math.max(0, math.floor(tonumber(s.gold) or 0))
  d.PLAYER_H = (d.PLAYER_LVL + d.PLAYER_STR + d.PLAYER_DEF * 2) * 5 d.PLAYER_B = d.PLAYER_H
  d.PLAYER_M = (d.PLAYER_LVL + d.PLAYER_INT * 4) * 2
  d.ITM_SLOTT = 0
  local at = 1
  for _, w in ipairs(s.weapons or {}) do if known("WEPS", w) then d.WEPS[at] = w if at == 1 then d.WEP1 = w elseif at == 2 then d.WEP2 = w elseif at == 3 then d.WEP3 = w end at = at + 1 end end
  at = 1
  for _, w in ipairs(s.rings or {}) do if known("SPELLS", w) then d.SPELLS[at] = w if at == 1 then d.MAG1 = w elseif at == 2 then d.MAG2 = w end at = at + 1 end end
  at = 1
  for _, k in ipairs(keys(s.items or {})) do
    local v = s.items[k]
    if type(k) == "string" and known("ITEMS", k) and at < 127 then local x = k .. string.format("%02d", clamp(math.floor(tonumber(v) or 1), 1, 99)) d.ITEMS[at] = x if at <= 5 then d["ITEM" .. at] = x end at = at + 1 end
  end
  return d
end

--- Where a save was made, the way the game itself finds it. nil: a server can't open that level (the DLC's come another way).
local function area(d)
  if d.AREA < 2 or d.AREA >= SceneManager.sceneCountInBuildSettings then return nil end
  return import("UnityEngine.SceneManagement.SceneUtility").GetScenePathByBuildIndex(d.AREA):match("([^/]+)%.unity$")
end

--- The four slots, for choosing who to bring along: { slot, name, level, class, empty }, and for sharing one: where, place, world
local list
function join.saves()
  if list then return list end
  list = {}
  for i = 0, 3 do
    local x = { slot = i, empty = true }
    if core.exists(Application.dataPath .. "/SAVE_" .. i .. ".MIDNIGHT") then
      local ok, d = pcall(Save.LOAD_FILE, i)
      if ok and d and d.PLAYER_NAME and d.PLAYER_NAME ~= "NULL" and d.PLAYER_NAME ~= "" then
        x = { slot = i, name = d.PLAYER_NAME, level = d.PLAYER_LVL, class = d.PLAYER_CLASS, where = area(d), world = {} }
        if x.where then x.place = { level = x.where, at = d.POS_X ~= 0 and { d.POS_X, d.POS_Y, d.POS_Z } or nil, yaw = d.ROT } end
        for n = 0, 24 do x.world["ZONE_" .. n] = d["ZONE_" .. n] end
      end
    end
    list[i + 1] = x
  end
  return list
end
events.on("sceneLoaded", function(_, _, additive) if not additive then list = nil end end)
hook.after("Save", "SAVE_FILE", function() list = nil end)

--- The number of a portrait by its name, 0 if this game doesn't have it.
function join.portrait_number(name)
  for _, m in each(Resources.FindObjectsOfTypeAll(Menus)) do
    if m.C_ART and m.C_ART.Length > 1 then for i, s in each(m.C_ART) do if s and s.name == name then return i end end end
  end
end

-- ---------------------------------------------------------------- the way in

-- via: a shorter way to the same server, or nil
function join.to(address, port, password, via)
  if not identity.ready then toast(identity.problem and "Your serial couldn't be made: " .. identity.problem or "One moment, your serial is being made", "bad") return false end
  if not menu_scene() then
    -- From inside a level: out of it first. Nothing of the running game comes along.
    join.next = { address, port, password, via }
    leave()
    Hold_Data.HD = nil Time.timeScale = 1
    SceneManager.LoadScene("MainMenu")
    return true
  end
  leave()
  local mods_ = {}
  for _, m in ipairs(mods.list()) do if m.running and m.id:sub(1, 7) ~= "server:" then mods_[#mods_ + 1] = m.name .. " " .. m.version end end
  session.Extras:Clear() for _, e in ipairs(mods_) do session.Extras:Add(e) end
  join.stage, ready_sent, told_saving, join.admin, join.home, join.trouble = "connecting", false, false, false, nil, nil
  if not session:Join(address, port, player_name(), password or "", identity.Mine, via) then join.trouble = session.Status join.stage = nil return false end
  return true
end

--- Everything the server has pinned up is here once the first list of players arrives.
function join.listed() if join.stage == "connecting" then join.stage = "downloading" end end

local function check_ready()
  if join.stage ~= "downloading" or ready_sent then return end
  local _, loading = scripts.count()
  if loading > 0 then return end
  ready_sent = true
  session:Send("event", packet():str("ready"):str("[]"), 0)
end

function join.start(t)
  if join.stage ~= "downloading" then return end
  local level = tostring(t.level)
  local map = maps.all[level]
  if not map and not Application.CanStreamedLevelBeLoaded(level) then join.trouble = "This server starts in \"" .. level .. "\", which isn't there" print(join.trouble) leave() return end
  mode, join.admin = t.characters == "server" and "server" or "own", t.admin == true
  join.mode = mode
  local d
  if mode == "own" then
    PlayerPrefs.SetInt("CURRENT_SAVE", settings.save_slot)
    d = Save.LOAD_FILE(settings.save_slot)
    if d.PLAYER_NAME == "NULL" or (d.PLAYER_NAME or "") == "" then d = fresh(t.starter) end
  elseif type(t.character) == "string" then
    d = fresh(t.starter)
    local ok, e = pcall(function() unpack_into(d, json.decode(t.character)) end)
    if not ok then print("Your character on this server couldn't be read: " .. tostring(e)) d = fresh(t.starter) end
  else d = fresh(t.starter) end
  -- The world of the save that's being shared. Yours waits here and is what gets written.
  own_world = nil
  if mode == "own" and type(t.world) == "table" then
    own_world = {}
    for i = 0, 24 do local k = "ZONE_" .. i local s = t.world[k] if type(s) == "string" and #s >= 16 and #s <= 64 and s:find("^%d+$") then own_world[k] = d[k] or "" d[k] = s end end
  end
  -- Your account's name, or the one the server gave you. A save that gets written keeps the name it had.
  own_name = d.PLAYER_NAME
  d.PLAYER_NAME = type(t.name) == "string" and t.name ~= "" and t.name or player_name()
  if d.PLAYER_H <= 1 then d.PLAYER_H = 100 d.PLAYER_B = 100 end
  local art = settings.character ~= "" and join.portrait_number(settings.character)
  if art then d.PLAYER_ART = art end
  join.home = { level = level, at = t.at, yaw = t.yaw }
  local at = type(t.at) == "table" and vec(tonumber(t.at[1]), tonumber(t.at[2]), tonumber(t.at[3])) or map and map.spawn or nil
  d.POS_X, d.POS_Y, d.POS_Z, d.ROT = 0, 0, 0, tonumber(t.yaw) or map and map.yaw or 0
  if at then d.POS_X, d.POS_Y, d.POS_Z = at.x == 0 and 0.01 or at.x, at.y, at.z end
  maps.last = nil
  Hold_Data.HD = d
  join.stage = "loading"
  waited = 0
  Time.timeScale = 1
  maps.load(level)
end

events.on("sceneLoaded", function(_, name, additive)
  local n = join.next
  if additive or not n then return end
  join.next = nil
  if name == "MainMenu" then after(0.3, function() join.to(n[1], n[2], n[3], n[4]) end, true) end
end, 300)

-- ---------------------------------------------------------------- and out again

events.on("playerReady", function() if join.stage == "loading" then join.stage = "playing" events.fire("together.playing") end end)

events.on("sceneLoaded", function(_, name, additive)
  if additive or not session.Online then return end
  -- through the pause menu, or a game over that got past us
  if (name == "MainMenu" or name == "Gameover") and (join.stage == "playing" or join.stage == "loading") then leave() end
end, 200)

function join.closed(why)
  local was = join.stage
  local b = mods.get("lunacid.basics")
  if b and b.camera and b.camera.forget then b.camera.forget() end                    -- how you see yourself is up to you again
  join.stage, join.mode, mode, join.admin, join.home = nil, nil, nil, false, nil
  if was and why and why ~= "Offline" then join.trouble = join.trouble or why end
  if (was == "playing" or was == "loading") and not menu_scene() and not join.next then
    -- the character belonged to that server: nothing of it goes back into a save
    Hold_Data.HD = nil
    Time.timeScale = 1
    SceneManager.LoadScene("MainMenu")
  end
end

-- What happens on a server stays there, unless you want it in your save.
hook.before("Save", "SAVE_FILE", function()
  if not join.stage then return end
  if mode == "own" and settings.save_back then return end
  if not told_saving then told_saving = true toast(mode == "server" and "This server keeps your character" or "Your own save stays as it was") end
  return false
end, -5000)

hook.before("Save", "SAVE_FILE", function(_, call)
  local d = call.CON and call.CON.CURRENT_PL_DATA
  if call.skip or not join.stage or not d or not own_name or own_name == "" or own_name == "NULL" then return end
  call.data.shown = d.PLAYER_NAME
  d.PLAYER_NAME = own_name
end, -950)
hook["finally"]("Save", "SAVE_FILE", function(_, call) if call.data.shown then call.CON.CURRENT_PL_DATA.PLAYER_NAME = call.data.shown end end)

hook.before("Save", "SAVE_FILE", function(_, call)
  local d = call.CON and call.CON.CURRENT_PL_DATA
  if call.skip or not join.stage or not d or not own_world then return end
  call.data.world = {}
  for k, s in pairs(own_world) do call.data.world[k] = d[k] d[k] = s end
end, -949)
hook["finally"]("Save", "SAVE_FILE", function(_, call) if call.data.world then for k, s in pairs(call.data.world) do call.CON.CURRENT_PL_DATA[k] = s end end end)

-- Some servers don't want people walking off into other levels.
hook.before("GOTO_LEVEL", "OnEnable", function(self)
  if join.stage ~= "playing" or rules.roam ~= false then return end
  self.gameObject:SetActive(false)
  toast("You can't leave this level on this server", "bad")
  return false
end, -100)

-- ---------------------------------------------------------------- coming back to life

--- Every death on a server ends here: at the spawn the server chose, with everything you carried.
--- keep: health and mana stay as they are. reload: even if we're in that level already, because the map is a new version.
function join.revive(at, yaw, level, keep, reload)
  local c, d, h = con(), game.data(), join.home or {}
  if not c then return end
  -- the spot we know belongs to the level we know; another level without one means that map's own start
  if level == nil or level == h.level then at, yaw = at or h.at, yaw or h.yaw end
  level = level or h.level or here_name()
  if not keep then d.PLAYER_H = c.PLAYER_MAX_HP d.PLAYER_B = c.PLAYER_MAX_HP d.PLAYER_M = math.max(d.PLAYER_M, c.PLAYER_MAX_MP) end
  local p = type(at) == "table" and vec(tonumber(at[1]), tonumber(at[2]), tonumber(at[3])) or nil
  if level == here_name() and not reload then
    local map = maps.all[level]
    game.teleport(p or map and map.spawn or pvp.spawn or me().transform.position, yaw)
  elseif maps.all[level] or Application.CanStreamedLevelBeLoaded(level) then maps.go(level, p, yaw)
  else game.teleport(pvp.spawn or me().transform.position) end
end

-- ---------------------------------------------------------------- telling the server how we are

local next_quick, next_full, last_full = 0, 0, nil
local HANDS = { "WEP1", "WEP2", "WEP3", "MAG1", "MAG2", "ITEM1", "ITEM2", "ITEM3", "ITEM4", "ITEM5" }
local worn, next_worn, again = "", 0, 0
--- The server should hear about it right away, not with the next round.
function join.report() last_full, next_full, next_quick = nil, 0, 0 end
local NAMES = { WEPS = "weapons", SPELLS = "rings" }

local function stacks(bag) local r = {} for _, s in each(bag) do if s and not StaticFuncs.IS_NULL(s) and #s > 2 then local n = tonumber(s:sub(-2)) if n then r[s:sub(1, -3)] = n end end end return r end

local function full(p, c, d)
  local t = { level = d.PLAYER_LVL, xp = d.XP, strength = d.PLAYER_STR, defense = d.PLAYER_DEF, speed = d.PLAYER_SPD, dexterity = d.PLAYER_DEX, intelligence = d.PLAYER_INT, resistance = d.PLAYER_RES, class = d.PLAYER_CLASS, model = current_portrait(), gold = d.GOLD }
  for bag, n in pairs(NAMES) do local r = {} for _, s in each(d[bag]) do local b = game.bare(s) if b ~= "" and b ~= "EMPTY" then r[#r + 1] = b end end t[n] = r end
  t.items = stacks(d.ITEMS) t.items.EMPTY = nil
  t.materials = {}
  for id, n in pairs(stacks(d.MATER)) do local e = content.find("material", id) t.materials[e and e.key or tostring(LocalizationManager.GetTranslation("Materials/MAT" .. math.floor((tonumber(id) or 0) / 2)) or id)] = n end
  t.equipped = { weapon1 = game.bare(d.WEP1), weapon2 = game.bare(d.WEP2), weapon3 = game.bare(d.WEP3), ring1 = game.bare(d.MAG1), ring2 = game.bare(d.MAG2) }
  for i = 1, 5 do t.equipped["item" .. i] = game.bare(d["ITEM" .. i]) end
  if mode == "server" and not kit.active() then t.character = json.encode(join.pack(d), false) end
  return t
end

function join.tick()
  check_ready()
  if join.stage == "loading" then
    -- a level that never arrives mustn't hold anybody. Long frames count little: that's the disk working.
    waited = waited + math.min(Time.unscaledDeltaTime, 0.25)
    if waited > 45 then
      waited = 0
      join.trouble = "\"" .. tostring(join.home and join.home.level) .. "\" didn't load. The F8 console may say why"
      print(join.trouble) leave()
    end
    return
  end
  if join.stage ~= "playing" then return end
  local p, c, d, now = me(), con(), game.data(), Time.unscaledTime
  if not p then return end
  if now >= next_worn then                                              -- somebody may leave a moment after changing their equipment
    next_worn = now + 0.1
    local s = "" for _, k in ipairs(HANDS) do s = s .. game.bare(d[k]) .. "|" end
    if s ~= worn then worn = s next_full, next_quick = 0, 0 end
  end
  if now < next_quick then return end
  next_quick = now + 0.25
  local at = p.transform.position
  session:Send("profile", packet():str(json.encode({ quick = true, at = { round(at.x, 0.01), round(at.y, 0.01), round(at.z, 0.01) }, yaw = round(p.ROT.y), health = round(d.PLAYER_H, 0.1), max_health = c.PLAYER_MAX_HP, mana = round(d.PLAYER_M, 0.1), max_mana = c.PLAYER_MAX_MP }, false)), 0)
  if now < next_full or c.Current_Gameplay_State == -100 then return end
  next_full = now + 2
  local ok, text = pcall(function() return json.encode(full(p, c, d), false) end)
  if not ok then print("Couldn't describe the character: " .. tostring(text)) next_full = now + 30 return end
  if (text ~= last_full or now > again) and #text < 58000 then              -- every ten seconds in any case, so nothing can stay lost
    last_full, again = text, now + 10
    session:Send("profile", packet():str(text), 0)
  end
end
events.on("together.playing", function() last_full, next_full = nil, 0 end)

return join
