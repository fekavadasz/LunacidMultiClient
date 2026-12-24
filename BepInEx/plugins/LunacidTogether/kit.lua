--[[ Borrowed gear. While a server script says so (me.kit{ ... }), you play with the health, mana, weapons and rings it lends you.
     Your own are set aside and come back afterwards, however it ends, and saving in between writes your own ones, never the
     borrowed ones. That's why this part lives here and not in the script. ]]
local gear = {}
local held = false                               -- only the numbers are lent, and they're in
local owner, spec                                -- which script lends, and what
local LIMITS = { health = { 1, 99999, 100 }, mana = { 0, 99999, 100 }, item_count = { 1, 99, 10 } }
local function names_of(t) local r = {} if type(t) == "table" then for n, on in pairs(t) do if type(n) == "string" and on == true then r[n] = true end end end return r end
local function overriding() return spec ~= nil and session.Online end
local function lending() return overriding() and spec.lend end                                                   -- or only the numbers, and everybody carries what's theirs
local FIELDS = { "WEPS", "SPELLS", "ITEMS", "ITEM1", "ITEM2", "ITEM3", "ITEM4", "ITEM5", "ITM_SLOTT", "WEP1", "WEP2", "WEP3", "MAG1", "MAG2", "HP_BOOST", "MP_BOOST", "PLAYER_H", "PLAYER_B", "PLAYER_M" }
local function kit_of(d) local k = {} for _, f in ipairs(FIELDS) do k[f] = d[f] end return k end
local function put(k, d) for _, f in ipairs(FIELDS) do d[f] = k[f] end end

local own, bags                                  -- what's mine; the borrowed bags, which is also how we recognise our own work
local applied, applied_text, items_text, items_due
local next_check = 0
local known = false                              -- the server puts their own choice into their hands, so don't fill them
function gear.hands_known() known = true end
local last                                       -- what was in the hands when it was last given back, in case the script only restarted

function gear.active() return own ~= nil end
local function borrowed(d) return bags and d and d.WEPS == bags.WEPS end

-- ---------------------------------------------------------------- what exists

local lists = {}
local function names(kind, folder, class, ok)
  if not lists[kind] then
    local r, seen = {}, {}
    for _, g in each(resources.game_all(folder)) do
      local c = g:GetComponent(class)
      if c and ok(c, g) and not seen[g.name] then seen[g.name] = true r[#r + 1] = g.name end
    end
    for _, n in ipairs(resources.names(folder)) do if not seen[n] then seen[n] = true r[#r + 1] = n end end      -- new ones, without making them
    table.sort(r)
    lists[kind] = r
  end
  return lists[kind]
end
function gear.weapons() return names("weapon", "WEPS", Weapon_scr, function(w) return w.special ~= 17 end) end          -- 17 deletes itself
function gear.rings() return names("ring", "MAGIC", Magic_scr, function(_, g) return g.name:sub(1, 4) ~= "DEV " end) end
--- Quick items that make sense in a fight. No keys, quest items or anything that changes your save for good.
function gear.items()
  return names("item", "ITEMS", Useable_Item, function(i, g)
    local n = i.ITEM_NAME or ""
    if not i.SPR or n:find("_Elixir$") or n == "Crystal_Shard" or n == "Health_ViaI" then return false end
    return i.type == 0 or n:find("_Lantern$") ~= nil or n == "Skeleton_Rattle" or content.find("item", g.name) ~= nil
  end)
end
for _, e in ipairs{ "modsLoaded", "content.changed", "together.session" } do events.on(e, function() lists = {} applied_text, items_text = nil, nil end) end
events.on("together.session", function() last, known, held = nil, false, false end)
gear.lists = { weapon = gear.weapons, ring = gear.rings, item = gear.items }

-- ---------------------------------------------------------------- borrowing

local function hold_stats(r)
  local c, d = con(), game.data()
  if c.PLAYER_MAX_HP ~= r.health or c.PLAYER_MAX_MP ~= r.mana then c.PLAYER_MAX_HP = r.health c.PLAYER_MAX_MP = r.mana c.MENU:SET() end
  if d.PLAYER_H > r.health then d.PLAYER_H = r.health end
  if d.PLAYER_B > d.PLAYER_H then d.PLAYER_B = d.PLAYER_H end
  if r.infinite_mana then
    local need = r.mana                                                                                      -- a spell can cost more than the bar holds
    for _, m in pairs{ c.EQ_MAG1 or false, c.EQ_MAG2 or false } do if m then need = math.max(need, m.MAG_COST) end end
    d.PLAYER_M = need
  elseif d.PLAYER_M > r.mana then d.PLAYER_M = r.mana end
end

--- The steps the game takes when you close the inventory. If a menu is open, closing it does this anyway.
local function reequip()
  items_due = true
  local c = con()
  if c.Current_Gameplay_State ~= 0 or not c.PL.HANDS.activeInHierarchy then return end
  if c.EQ_WEP then c.EQ_WEP.cooling = 0 end
  c.EQ_SLOT = c.EQ_SLOT - 1
  c.bypass_thing = true
  c:OnSwap()
  c:EQMagic()
end

local function pour(bag, list, first)
  local n = bag.Length
  bag[0] = first
  for i = 1, n - 1 do bag[i] = list[i] end
end

local function quick_of(d) local q = {} for i = 1, 5 do q[i] = d["ITEM" .. i] or "" end return q end

--- first: they get this gear for the first time and nobody knows what they'd like, so their hands are filled for them.
--- Otherwise what they took off stays off.
local function fill_items(d, r, quick, first)
  local allowed = filter(gear.items(), function(i) return not r.no_items[i] end)
  local function stack(name)
    local g = Resources.Load("ITEMS/" .. name)
    local i = g and g:GetComponent(Useable_Item)
    return name .. string.format("%02d", i and i.type ~= 0 and 1 or clamp(round(r.item_count), 1, 99))
  end
  pour(d.ITEMS, map(allowed, stack), "EMPTY0")
  -- keep the quick slots you had where possible; with five or fewer to choose from, take them all
  local slots = {}
  local function want(n) if n ~= "" and contains(allowed, n) and not contains(slots, n) then slots[#slots + 1] = n end end
  for _, q in ipairs(quick) do want(game.bare(q)) end
  if first and (#allowed <= 5 or #slots == 0) then for _, a in ipairs(allowed) do want(a) end end
  for i = 1, 5 do d["ITEM" .. i] = slots[i] and stack(slots[i]) or "" end
  d.ITM_SLOTT = clamp(d.ITM_SLOTT, 0, math.max(0, math.min(#slots, 5) - 1))
end

local function fill(d, r, full)
  local h = applied and not full and clamp(d.PLAYER_H / math.max(1, applied.health), 0, 1) or 1
  local m = applied and not full and clamp(d.PLAYER_M / math.max(1, applied.mana), 0, 1) or 1
  local items = r.item_count .. json.encode(r.no_items, false)
  if full or items ~= items_text then items_text = items fill_items(d, r, full and quick_of(last or own) or quick_of(d), full and not last and not known) end
  applied, applied_text = copy(r), json.encode(r, false)
  local weapons, rings = filter(gear.weapons(), function(w) return not r.no_weapons[w] end), filter(gear.rings(), function(w) return not r.no_rings[w] end)
  pour(d.WEPS, weapons, "EMPTY") pour(d.SPELLS, rings, "EMPTY")
  local function keep(now, allowed, must) local b = game.bare(now) return b ~= "" and contains(allowed, b) and b or must and allowed[1] or "" end
  d.WEP1 = keep(d.WEP1, weapons, full and not last and not known) d.WEP2 = keep(d.WEP2, weapons) d.WEP3 = keep(d.WEP3, weapons)
  d.MAG1 = keep(d.MAG1, rings) d.MAG2 = keep(d.MAG2, rings)
  hold_stats(r)
  d.PLAYER_H = math.max(1, r.health * h) d.PLAYER_B = d.PLAYER_H
  d.PLAYER_M = r.mana * m
  reequip()
end

local function borrow(d, r)
  own = kit_of(d)
  if last then for _, f in ipairs{ "WEP1", "WEP2", "WEP3", "MAG1", "MAG2" } do d[f] = last[f] end end
  bags = {}
  for _, b in ipairs{ "WEPS", "SPELLS", "ITEMS" } do bags[b] = array("String", 128) d[b] = bags[b] end
  fill(d, r, true)
end

local function add_to(bag, name)
  if not bag or name == "" then return end
  local free
  for i = 0, bag.Length - 1 do
    if game.bare(bag[i]) == name then return end
    if not free and (bag[i] == nil or bag[i] == "") then free = i end
  end
  if free then bag[free] = name end
end

--- Picked up something forbidden: keep it for later, but out of this fight.
local function sweep(bag, mine, forbidden)
  if not next(forbidden) then return end
  local left, out = {}, false
  for i = 1, bag.Length - 1 do
    local s = bag[i]
    if s and s ~= "" then
      if forbidden[game.bare(s)] then out = true if mine then add_to(mine, game.bare(s)) end else left[#left + 1] = s end
    end
  end
  if out then pour(bag, left, bag[0]) end
end

-- ---------------------------------------------------------------- giving it back

local function forget() own, bags, applied, applied_text, items_text = nil, nil, nil, nil, nil end
--- The game carries your data between areas in here; it may still be the borrowed one.
local function return_held() local h = Hold_Data.HD if own and borrowed(h) then put(own, h) end end

local function restore()
  local c, d = con(), game.data()
  local mine = borrowed(d)
  if mine then last = kit_of(d) last.WEPS, last.SPELLS, last.ITEMS = nil, nil, nil put(own, d) c:SkillSet() c.MENU:SET() end
  return_held()
  forget()
  if mine then reequip() end
end

events.on("update", function()
  local c, d = con(), game.data()
  if not c or not d then return end
  if items_due and c.Current_Gameplay_State == 0 then items_due = false c:EQITEMS() end                      -- not every menu does this when it closes
  if not lending() then
    if own then restore() end
    if not overriding() then return end
    if Time.unscaledTime >= next_check then
      next_check = Time.unscaledTime + 0.25
      for kind, l in pairs{ weapon = spec.no_weapons, ring = spec.no_rings, item = spec.no_items } do
        if next(l) then for _, s in ipairs(totable(d[kind == "weapon" and "WEPS" or kind == "ring" and "SPELLS" or "ITEMS"])) do if s and l[game.bare(s)] then ops.run{ "take", kind, game.bare(s) } end end end
      end
    end
    if not held then d.PLAYER_H, d.PLAYER_B = spec.health, spec.health
    elseif held ~= spec.health then d.PLAYER_H = math.max(1, d.PLAYER_H * spec.health / held) d.PLAYER_B = d.PLAYER_H end         -- an admin changed it: as full as before
    held = spec.health
    hold_stats(spec)                     -- the new numbers, and all of them
    return
  end
  local r = spec
  if not own or not borrowed(d) then borrow(d, r)                                                            -- just switched on, or a save was loaded fresh
  elseif Time.unscaledTime >= next_check then
    next_check = Time.unscaledTime + 0.25
    if json.encode(r, false) ~= applied_text then fill(d, r, false) end
    sweep(d.WEPS, own.WEPS, r.no_weapons) sweep(d.SPELLS, own.SPELLS, r.no_rings) sweep(d.ITEMS, nil, r.no_items)
  end
  hold_stats(r)
end)

--- who is anything unique. The newest one counts, and only whoever lent something can end it.
function gear.lend(who, t)
  owner = who
  spec = { lend = t.lend ~= false, infinite_mana = t.infinite_mana == true, no_weapons = names_of(t.no_weapons), no_rings = names_of(t.no_rings), no_items = names_of(t.no_items) }
  for k, l in pairs(LIMITS) do local n = tonumber(t[k]) spec[k] = n and n == n and clamp(n, l[1], l[2]) or l[3] end
end
function gear.take_back(who)
  if who ~= owner then return end
  owner, spec = nil, nil
  if held then held = false if me() and con() then con():SkillSet() con().MENU:SET() end end
  if not own then return end
  if me() and con() then restore() else return_held() forget() end         -- without a body we're in a menu or loading
end
core.undo(function() if owner then gear.take_back(owner) end end)

--- A fresh life starts with a full bag.
events.on("together.respawned", function()
  local d = game.data()
  if not own or not borrowed(d) then return end
  fill_items(d, spec, quick_of(d))
  d.PLAYER_M = spec.mana
  con():EQITEMS()
end)

--- A real pickup during a match belongs to your real inventory.
events.on("together.granted", function(kind, name)
  if not own then return end
  name = game.bare(name)
  if kind ~= 3 then add_to(kind == 0 and own.WEPS or own.SPELLS, name) return end
  if name == "" or not own.ITEMS then return end
  local function more(s) return name .. string.format("%02d", math.min(99, (tonumber(s:sub(-2)) or 0) + 1)) end
  local at, free
  for i = 0, own.ITEMS.Length - 1 do
    local s = own.ITEMS[i]
    if game.bare(s) == name then at = at or i elseif not free and (s == nil or s == "") then free = i end
  end
  if at then own.ITEMS[at] = more(own.ITEMS[at]) elseif free then own.ITEMS[free] = name .. "01" end
  for i = 1, 5 do if game.bare(own["ITEM" .. i]) == name then own["ITEM" .. i] = more(own["ITEM" .. i]) end end
end)

-- saving writes your own things; this has to come before the core looks for modded items
hook.before("Save", "SAVE_FILE", function(_, call)
  local d = call.CON and call.CON.CURRENT_PL_DATA
  if not own or not borrowed(d) then return end
  call.data.borrowed = kit_of(d)
  put(own, d)
end, -1000)
hook["finally"]("Save", "SAVE_FILE", function(_, call) if call.data.borrowed then put(call.data.borrowed, call.CON.CURRENT_PL_DATA) end end, 1000)

-- borrowed gear doesn't earn the "collect everything" achievements
for _, f in ipairs{ "CheckForAllWeps", "CheckForAllSpells" } do hook.before("CONTROL", f, function() if own then return false end end) end

return gear
