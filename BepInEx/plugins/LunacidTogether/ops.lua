--[[ Orders from the server: give, take, teleport and so on. Only the server itself can send them (the connection makes
     sure of that), and they're limited to the character you play there. They wait while a level is loading. ]]
local ops = { factors = {}, hold = {} }
local waiting = {}

local BAG, SLOT = { weapon = "WEPS", ring = "SPELLS", item = "ITEMS", material = "MATER" }, { weapon = { "WEP1", "WEP2", "WEP3" }, ring = { "MAG1", "MAG2" }, item = { "ITEM1", "ITEM2", "ITEM3", "ITEM4", "ITEM5" } }
local FOLDER = { weapon = "WEPS/", ring = "MAGIC/", item = "ITEMS/" }
local STAT = { level = "PLAYER_LVL", xp = "XP", strength = "PLAYER_STR", defense = "PLAYER_DEF", speed = "PLAYER_SPD", dexterity = "PLAYER_DEX", intelligence = "PLAYER_INT", resistance = "PLAYER_RES", gold = "GOLD", health = "PLAYER_H", mana = "PLAYER_M" }

local function num(v, a, b, d) v = tonumber(v) if not v or v ~= v then return d end return clamp(v, a, b) end
local function place(t) return type(t) == "table" and vec(num(t[1], -1e5, 1e5, 0), num(t[2], -1e5, 1e5, 0), num(t[3], -1e5, 1e5, 0)) or nil end

-- ---------------------------------------------------------------- the hands after the bag changed

local due = {}
local function refresh(kind) due[kind] = true end
local function settle(c)
  if not next(due) or c.Current_Gameplay_State ~= 0 or not c.PL.HANDS.activeInHierarchy then return end
  if due.weapon then
    if alive(c.EQ_WEP) then c.EQ_WEP.cooling = 0 end
    -- stay on the same hand, unless there's nothing in it and something in another
    local d, now = c.CURRENT_PL_DATA, clamp(c.EQ_SLOT, 0, 2)
    if StaticFuncs.IS_NULL(d[SLOT.weapon[now + 1]]) then for i, k in ipairs(SLOT.weapon) do if not StaticFuncs.IS_NULL(d[k]) then now = i - 1 break end end end
    c.EQ_SLOT = now - 1
    c.bypass_thing = true
    c:OnSwap()
  end
  if due.ring then c:EQMagic() end
  if due.item then c:EQITEMS() end
  due = {}
end

local function without(bag, keep_)
  local left = {}
  for _, s in each(bag) do if s and s ~= "" and keep_(s) then left[#left + 1] = s end end
  for i = 0, bag.Length - 1 do bag[i] = left[i + 1] or "" end
end

local function same(s, name) return game.bare(s):lower() == name:lower() end

local function pack_slots(d) local q = {} for i = 1, 5 do local s = d["ITEM" .. i] if s and not StaticFuncs.IS_NULL(s) then q[#q + 1] = s end end for i = 1, 5 do d["ITEM" .. i] = q[i] or "" end end

local function take(d, kind, name, n)
  if kind == "gold" then d.GOLD = math.max(0, d.GOLD - math.floor(tonumber(name) or tonumber(n) or 0)) return end
  if kind == "material" then
    local id = content.material_id(name)
    if id then for _ = 1, n or 99 do if not game.has("material", tostring(id)) then break end con():RemoveMatter(tostring(id)) end end
    return
  end
  local bag = d[BAG[kind]]
  if kind == "item" and n then
    local left
    local function less(s) left = math.max(0, (tonumber(s:sub(-2)) or 1) - n) return left > 0 and s:sub(1, -3) .. string.format("%02d", left) or "" end
    for i = 0, bag.Length - 1 do if bag[i] and same(bag[i], name) then bag[i] = less(bag[i]) end end
    for i = 1, 5 do if same(d["ITEM" .. i], name) then d["ITEM" .. i] = less(d["ITEM" .. i]) end end
    without(bag, function() return true end)
  else
    without(bag, function(s) return not same(s, name) end)
    for _, k in ipairs(SLOT[kind]) do if same(d[k], name) then d[k] = "" end end
  end
  if kind == "item" then pack_slots(d) end
  refresh(kind)
end

local function clear(d, kind)
  for k in pairs(kind and { [kind] = 1 } or { weapon = 1, ring = 1, item = 1, material = 1, gold = 1 }) do
    if k == "gold" then d.GOLD = 0
    else
      local bag = d[BAG[k]]
      without(bag, function(s) return s:sub(1, 5) == "EMPTY" end)
      for _, s in ipairs(SLOT[k] or {}) do d[s] = "" end
      if SLOT[k] then refresh(k) end
    end
  end
end

--- Quick items that got in with other capitals get their real name back, two stacks of the same become one.
local function tidy(d)
  local bag, at, changed = d.ITEMS, {}, false
  local function real(s) local b = game.bare(s) local p = b ~= "" and content.proper("item", b) return p and p ~= b and p .. s:sub(-2) or nil end
  for i = 0, bag.Length - 1 do
    local s = bag[i]
    if s and s ~= "" and s:sub(1, 5) ~= "EMPTY" then
      local r = real(s)
      if r then s, bag[i], changed = r, r, true end
      local b = game.bare(s)
      if at[b] then if changed then bag[at[b]] = b .. string.format("%02d", math.min(99, (tonumber(bag[at[b]]:sub(-2)) or 1) + (tonumber(s:sub(-2)) or 1))) bag[i] = "" end else at[b] = i end
    end
  end
  for i = 1, 5 do
    local r = real(d["ITEM" .. i])
    if r then d["ITEM" .. i] = r changed = true end
    local b = game.bare(d["ITEM" .. i])
    if changed and at[b] then d["ITEM" .. i] = bag[at[b]] for k = 1, i - 1 do if game.bare(d["ITEM" .. k]) == b then d["ITEM" .. i] = "" break end end end
  end
  if changed then without(bag, function() return true end) pack_slots(d) refresh("item") end
end

local function give(d, kind, name, n)
  n = math.floor(num(n, 1, 99, 1))
  if kind == "gold" then d.GOLD = d.GOLD + math.floor(num(name, 0, 1e6, 0)) return end
  name = tostring(name)
  if kind == "material" then name = content.material_id(name) if not name then return end content.give("material", name, n) return end
  local e = content.find(kind, name)
  name = e and e.key or content.proper(kind, name) or name
  if not FOLDER[kind] or name:find("[/\\.]") or not Resources.Load(FOLDER[kind] .. name) then print("The server gave something this game doesn't have: " .. kind .. " " .. name) return end
  content.give(kind, name, n)
  -- the first weapon or ring goes straight into the hand
  local s = SLOT[kind]
  if kind ~= "item" and StaticFuncs.IS_NULL(d[s[1]]) and StaticFuncs.IS_NULL(d[s[2]]) and StaticFuncs.IS_NULL(d[s[3] or s[2]]) then for _, x in each(d[BAG[kind]]) do if x and same(x, name) then d[s[1]] = x refresh(kind) break end end end
end

local function equip(d, kind, name, slot)
  local s = SLOT[kind]
  if not s or kind == "weapon" and num(slot, 1, #s, 1) >= 3 and not core.inventory() then return end       -- no third place here: it stays in the bag
  local at = math.floor(num(slot, 1, #s, 1))
  slot = s[at]
  local found = ""
  if name ~= "" then
    for _, x in each(d[BAG[kind]]) do if x and same(x, name) then found = x break end end
    if found == "" then return end
    for _, k in ipairs(s) do if k ~= slot and same(d[k], name) then d[k] = d[slot] or "" end end
  end
  d[slot] = found
  if kind == "weapon" and found ~= "" then con().EQ_SLOT = at - 1 end                    -- given a weapon for a place, you want to hold it
  if kind == "item" then pack_slots(d) end
  refresh(kind)
end

-- ---------------------------------------------------------------- a whole equipment page

local page                                       -- what's still to be put on: { weapon = { "RAPIER", "" }, ..., till = when we stop waiting }
local function in_bag(d, kind, name) for _, x in each(d[BAG[kind]]) do if x and x ~= "" and same(x, name) then return x end end end

--- Every kind as soon as all of it is in the bag. What isn't there in the end stays out.
local function dress(d)
  if not page then return end
  local late = Time.unscaledTime > page.till
  for _, kind in ipairs{ "weapon", "ring", "item" } do
    local want = page[kind]
    if want then
      local found, all = {}, true
      for i = 1, #SLOT[kind] do
        local n = type(want[i]) == "string" and want[i] or ""
        found[i] = n ~= "" and in_bag(d, kind, n) or ""
        if n ~= "" and found[i] == "" then all = false end
      end
      if all or late then
        if kind == "item" then tidy(d) for i, x in ipairs(want) do found[i] = type(x) == "string" and x ~= "" and in_bag(d, kind, x) or "" end end
        for i, s in ipairs(SLOT[kind]) do d[s] = found[i] end
        if kind == "item" then pack_slots(d) end                            -- the game can't have a gap between quick items, it closes them itself
        refresh(kind)
        page[kind] = nil
      end
    end
  end
  if not page.weapon and not page.ring and not page.item then
    page = nil
    session:Send("event", packet():str("worn"):str("[]"), 0)
    join.report()
  end
end

-- ---------------------------------------------------------------- what each order does

local DO = {}
function DO.give(t, p, c, d) give(d, t[2], t[3], t[4]) end
function DO.take(t, p, c, d) if BAG[t[2]] or t[2] == "gold" then take(d, t[2], tostring(t[3] or ""), t[4] and math.floor(num(t[4], 1, 99, 1))) end end
function DO.clear(t, p, c, d) if t[2] == nil or BAG[t[2]] or t[2] == "gold" then clear(d, t[2]) end end
function DO.equip(t, p, c, d) equip(d, t[2], tostring(t[3] or ""), t[4]) end
function DO.wear(t) kit.hands_known() page = { till = Time.unscaledTime + 8 } for _, k in ipairs{ "weapon", "ring", "item" } do page[k] = type(t[k]) == "table" and t[k] or nil end end
function DO.set(t, p, c, d)
  if t[2] == "max_health" or t[2] == "max_mana" then ops.hold[t[2]] = num(t[3], 1, 99999) if not ops.hold[t[2]] then c:SkillSet() c.MENU:SET() end return end
  local f = STAT[t[2]]
  if not f then return end
  d[f] = (f == "PLAYER_H" or f == "PLAYER_M") and num(t[3], 0, 99999, 1) or math.floor(num(t[3], 0, 1e7, 1))
  if f == "PLAYER_H" then d.PLAYER_B = d.PLAYER_H elseif f ~= "GOLD" and f ~= "XP" and f ~= "PLAYER_M" then c:SkillSet() end
  c.MENU:SET()
end
function DO.heal(t) game.heal(num(t[2], 0, 1, 1)) end
function DO.hurt(t, p) p:Hurt(Vector2(num(t[2], 0, 99999, 0), math.floor(num(t[3], 0, 5, 0)))) end
function DO.kill(t, p, c, d) p.GOD = false d.PLAYER_H = 0 p:Die() end
function DO.respawn(t) join.revive(t.at, tonumber(t.yaw), type(t.level) == "string" and t.level or nil, t.keep == true, t.reload == true) end
function DO.teleport(t, p)
  local at = place(t.at)
  if type(t.level) == "string" and t.level ~= here_name() then
    if maps.all[t.level] or Application.CanStreamedLevelBeLoaded(t.level) then maps.go(t.level, at, tonumber(t.yaw)) end
  elseif at then game.teleport(at, tonumber(t.yaw)) end
end
function DO.push(t, p) local v = place(t.at) if v and p.BODY then p.BODY.velocity = Vector3.ClampMagnitude(p.BODY.velocity + v, 200) p.grounded = false end end
function DO.factor(t) if contains({ "speed", "jumpHeight", "gravity" }, t[2]) then ops.tweak("server", t[2], num(t[3], 0, 20, 1)) end end
function DO.freeze(t, p) p.Freeze = t[2] == true ops.frozen = t[2] == true end
function DO.noclip(t) noclip.set(t[2] == true) end
function DO.god(t, p) p.GOD = t[2] == true ops.god = t[2] == true end
function DO.model(t) join.given = true wear(tostring(t[2])) end
function DO.effect(t, p) if tostring(t[2]):find("^%u+/[%w_ ]+$") then pvp.effect(t[2], p.transform.position, 5) end end
--- The name everybody sees, also in the game's own menus and conversations.
function DO.name(t, p, c, d) d.PLAYER_NAME = ui.plain(tostring(t[2])):sub(1, 40) c.MENU:SET() end
function DO.message(t) game.message(ui.tags(tostring(t[2]):sub(1, 300))) end

--- The server's say in how you see yourself. who: "server", or one of its client scripts.
local VIEWS = { first = true, left = true, right = true, third = true }
function ops.camera(t, who)
  local b = mods.get("lunacid.basics")
  if not b or not b.camera or not b.camera.rule then return end
  local r = t and { view = VIEWS[t.view] and t.view or nil, side = num(t.side, 0, 1.2), height = num(t.height, 0, 0.8) } or nil
  b.camera.rule(who or "server", r and next(r) and r or nil)
end

--- What the server does to the inventory: { weapons = 3, settings = false }. who: one of its client scripts. The game's own again without any.
local bags = {}
function ops.inventory(t, who)
  bags[who] = t
  local third, bare = false, false
  for _, b in pairs(bags) do third, bare = third or b.weapons == 3, bare or b.settings == false end
  core.inventory(third, bare)
end
core.undo(function() core.inventory(false, false) end)

--- The keys this server has a use for, and where you had put them. They're kept over there, by your serial.
local function server_keys() local b = mods.get("lunacid.basics") return b and b.server_keys end
local function report(name, t) if session.Online then session:Send("event", packet():str(name):str(json.encode(t, false)), 0) end end
function ops.keybinds(t)
  local k = server_keys()
  if k then k.sheet(t.list, t.mine, function(id, down) report("keybind", { id, down }) end, function(id, path) report("keybind_set", { id, path or false }) end) end
end

function ops.run(t)
  -- these don't need a body
  if t[1] == "toast" then toast(tostring(t[2]):sub(1, 200), ui.color(t[3])) return end
  if t[1] == "admin" then join.admin = t[2] == true toast(join.admin and "You're an admin now" or "You aren't an admin any more") return end
  if t[1] == "spawn" then join.home = { level = tostring(t.level), at = t.at, yaw = tonumber(t.yaw) } return end
  if t[1] == "keybinds" then ops.keybinds(t) return end
  if t[1] == "sound" then sounds.play(t) return end
  if t[1] == "sound_stop" then sounds.stop(t) return end
  if t[1] == "camera" then ops.camera(type(t.rule) == "table" and t.rule or nil) return end
  if not DO[t[1]] then return end
  if not me() or con().Current_Gameplay_State == -100 then if #waiting < 400 then waiting[#waiting + 1] = t end return end
  local ok, e = pcall(DO[t[1]], t, me(), con(), game.data())
  if not ok then print("Order " .. tostring(t[1]) .. ": " .. tostring(e)) end
end

-- ---------------------------------------------------------------- factors: several sources, one result

local factors, applied, who = {}, {}, nil
--- source is anything unique: "server", or one client script. 1 takes it back.
function ops.tweak(source, field, k) factors[field] = factors[field] or {} factors[field][source] = k ~= 1 and k or nil end
function ops.forget(source) ops.camera(nil, source) ops.inventory(nil, source) for _, f in pairs(factors) do f[source] = nil end end

local function apply(p)
  local id = p:GetInstanceID()
  if id ~= who then who, applied = id, {} end
  for field, all in pairs(factors) do
    local k = 1
    for _, x in pairs(all) do k = k * x end
    k = math.max(k, 0.0001)
    local was = applied[field] or 1
    if k ~= was then p[field] = p[field] / was * k applied[field] = k end
  end
end

events.on("update", function()
  local p, c = me(), con()
  if not p then return end
  if join.stage == "playing" and #waiting > 0 and c.Current_Gameplay_State ~= -100 then local l = waiting waiting = {} for _, t in ipairs(l) do ops.run(t) end end
  apply(p)
  if page and join.stage == "playing" and c.Current_Gameplay_State == 0 then dress(c.CURRENT_PL_DATA) end
  settle(c)
  local h = ops.hold
  if h.max_health and c.PLAYER_MAX_HP ~= h.max_health or h.max_mana and c.PLAYER_MAX_MP ~= h.max_mana then
    if h.max_health then c.PLAYER_MAX_HP = h.max_health end
    if h.max_mana then c.PLAYER_MAX_MP = h.max_mana end
    c.MENU:SET()
  end
  if ops.god then p.GOD = true end
end)

events.on("together.session", function() local b = mods.get("lunacid.basics") if b and b.camera and b.camera.forget then b.camera.forget() end if b and b.server_keys then b.server_keys.forget() end page = nil waiting, factors, due, ops.hold, ops.god, ops.frozen = {}, {}, {}, {}, nil, nil end)
return ops
