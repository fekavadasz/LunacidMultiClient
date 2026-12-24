--[[ New weapons, rings, quick items, materials, recipes, classes, texts, loot, shop goods and dialog.

     content.weapon("STAR RAPIER", { base = "RAPIER", name = "Star Rapier", damage = 14, tint = "#9FC8FF" })

     Whatever a mod adds never goes into the game's own save file, because the game crashes on things it
     doesn't know. It's kept next to it (BepInEx/config/lua-saves) and put back on loading. ]]
content = { all = {} }

local folders = { weapon = "WEPS", ring = "MAGIC", item = "ITEMS" }
local pickups = { weapon = 0, ring = 1, gold = 2, item = 3, material = 4 }
local by = { weapon = {}, ring = {}, item = {}, material = {} }       -- key -> entry; materials by number
local texts = {}

-- ---------------------------------------------------------------- texts

--- content.text("Weapons/RAPIER", "Pointy Thing"). Any text of the game, by its term. Optionally only for one language.
function content.text(term, text, language)
  local t = texts[term] or {}
  local k = language or "*"
  local before = t[k]
  t[k] = text or ""
  texts[term] = t
  core.undo(function() if t[k] == text then t[k] = before end end)
end

hook.before("I2.Loc.LocalizationManager", "GetTranslation", function(_, call)
  local t = texts[call.Term]
  if not t then return end
  local s = t[LocalizationManager.CurrentLanguage] or t["*"]
  if s then call.result = s return false end
end)

-- ---------------------------------------------------------------- numbers with readable names

local nice = {
  weapon = { damage = "WEP_DAMAGE", reach = "WEP_REACH", cooldown = "WEP_COOLDOWN", charge_speed = "CHARGE_SPEED", guard = "WEP_GUARD", element = "WEP_ELEMENT", weight = "WEP_WEIGHT", growth = "WEP_GROWTH", backstep = "WEP_BACKSTEP", upgrade = "UPGRADE" },
  ring = { damage = "MAG_DAMAGE", cost = "MAG_COST", hold_time = "MAG_CHARGE_TIME", element = "MAG_ELEM", life = "MAG_LIFE", color = "MAG_COLOR", cast = "MAG_CHILD", blood_cost = "MAG_BL" },
  item = { cast = "ITM_CAST", effect = "effect" },
}
content.elements = { Normal = 0, Fire = 1, Ice = 2, Poison = 3, Light = 4, Dark = 5 }
local class_of = { weapon = Weapon_scr, ring = Magic_scr, item = Useable_Item }

--- Gives every renderer its own copy of its materials, then calls f(material, renderer) on each.
function content.paint(go, f)
  for _, r in ipairs(components(go, Renderer)) do
    if not is(r, ParticleSystemRenderer) and not is(r, TrailRenderer) then
      local mats = {}
      for i, m in ipairs(totable(r.sharedMaterials)) do mats[i] = Material(m) f(mats[i], r) end
      r.sharedMaterials = mats
    end
  end
end

local special = {}
local grip_of

--[[ The fist, as a place to put things: metres, z points forward, y up, the middle of the fist is 0, 0, 0. It fits the hand
     of RITUAL DAGGER and the weapons held like it, so base = "RITUAL DAGGER" goes with model = { file, grip = true }. ]]
grip_of = function(go)
  local g = go.transform:Find("GRIP")
  if g then return g end
  g = GameObject("GRIP").transform
  g:SetParent(go.transform, false)
  g.localPosition = vec(0, -0.13, 0) g.localRotation = Quaternion.Euler(0, -90, 0) g.localScale = Vector3.one * 2
  g.gameObject.layer = go.layer
  return g
end
--- A second hand, the mirror image of the first: left_hand = { position, rotation }, where that fist is, seen from the right one.
function special.left_hand(go, _, v)
  local skin
  for _, r in ipairs(components(go, SkinnedMeshRenderer)) do if r.name:sub(1, 4) == "HAND" then skin = r break end end
  if not skin then return end
  local top = skin.transform
  while top.parent ~= go.transform do top = top.parent end
  local copy_ = Object.Instantiate(top.gameObject, go.transform)
  copy_.transform.localPosition, copy_.transform.localRotation, copy_.transform.localScale = top.localPosition, top.localRotation, top.localScale
  local place, mirror = GameObject("LEFT_HAND").transform, GameObject("mirror").transform
  place:SetParent(grip_of(go), false) mirror:SetParent(place, false)
  copy_.transform:SetParent(mirror, true)
  mirror.localScale = vec(-1, 1, 1)
  place.localPosition, place.localRotation = v.position or Vector3.zero, Quaternion.Euler(v.rotation or Vector3.zero)
  local grip, layer = grip_of(go), go.layer
  -- something in that hand too: left_hand = { model = "models/x.glb", at = , turn = , scale = }. Its pieces end in _LEFT
  if v.model then
    local new = Object.Instantiate(assets.model(v.model), place)
    for _, t in ipairs(components(new, Transform)) do t.gameObject.layer = layer t.name = t.name .. "_LEFT" end
    new.name = "ITEM_LEFT"
    new.transform.localPosition, new.transform.localRotation, new.transform.localScale = v.at or Vector3.zero, Quaternion.Euler(v.turn or Vector3.zero), Vector3.one * (v.scale or 1)
  end
  -- links of a chain between the two: whoever moves the hands hangs them up
  if v.link then
    for i = 1, clamp(v.links or 20, 1, 40) do
      local l = Object.Instantiate(assets.model(v.link), grip)
      for _, t in ipairs(components(l, Transform)) do t.gameObject.layer = layer t.name = "LINK" end
      l.name = "LINK_" .. i
      l.transform.localScale = Vector3.one
    end
  end
end
function special.tint(go, _, v) content.paint(go, function(m) if m:HasProperty("_Color") then m.color = v end end) end
function special.texture(go, _, v)
  local t = type(v) == "string" and assets.texture(v, true) or v
  content.paint(go, function(m) m.mainTexture = t end)
end
function special.scale(go, _, v) go.transform.localScale = go.transform.localScale * v end
function special.icon(_, main, v)
  local s = type(v) == "string" and assets.sprite(v, true) or v
  if is(main, Magic_scr) then main.ICON = s main.ICON2 = s elseif is(main, Useable_Item) then main.SPR = s end
end
function special.model(go, _, v)
  -- The new model takes the place of the old meshes, in the hand and everywhere else.
  local m = type(v) == "string" and assets.model(v) or (v.file and assets.model(v.file)) or v.object or v
  local first
  local mine = go.transform:Find("GRIP")                                        -- a second hand and what it holds may be there already
  for _, r in ipairs(components(go, Renderer)) do
    if not (mine and r.transform:IsChildOf(mine)) and not is(r, ParticleSystemRenderer) and not is(r, TrailRenderer) and r.name:sub(1, 4) ~= "HAND" then first = first or r.transform r.enabled = false end
  end
  local new = Object.Instantiate(m, type(v) == "table" and v.grip and grip_of(go) or first or go.transform)
  new.transform.localPosition = type(v) == "table" and v.position or Vector3.zero
  new.transform.localRotation = Quaternion.Euler(type(v) == "table" and v.rotation or Vector3.zero)
  new.transform.localScale = Vector3.one * (type(v) == "table" and v.scale or 1)
  for _, t in ipairs(components(new, Transform)) do t.gameObject.layer = (first or go.transform).gameObject.layer end
end

local ours = { hold = 1, inspect = 1, replace = 1, blank = 1, base = 1, name = 1, description = 1, recipe = 1, number = 1, use = 1, make = 1, setup = 1, title = 1, kind = 1, key = 1, mod = 1 }

--- Applies { damage = 5, tint = "#fff", ANY_FIELD = value } to a weapon, ring or item prefab.
function content.apply(kind, go, values)
  local main = go:GetComponent(class_of[kind])
  for k, v in pairs(values) do
    if not ours[k] then
      if special[k] then special[k](go, main, v)
      else
        local field = nice[kind][k] or k
        if k == "element" and type(v) == "string" then v = content.elements[v] or error("no element called " .. v, 0) end
        -- one wrong value shouldn't take the whole thing with it: a quick item that can't be made stops the game from loading
        local ok, e = pcall(function() main[field] = v end)
        if not ok then print(go.name .. ": " .. tostring(e)) end
      end
    end
  end
  return main
end

-- ---------------------------------------------------------------- adding things

local function check(kind, key, def)
  if type(key) ~= "string" or key == "" or key:find("[%d|/_]") then error("the name of a " .. kind .. " can't contain digits, | / or _ (the game keeps levels and counts there): " .. tostring(key), 3) end
  if kind == "weapon" or kind == "ring" then key = key:upper() end
  if by[kind][key] and not (def and def.replace) then error(key .. " exists already", 3) end
  return key
end

local function add(kind, key, def)
  local e = copy(def)                     -- the list's own copy, so nobody's notes end up on the weapon
  e.kind = kind e.key = key e.title = def.name or key e.description = def.description or ""
  local m = core.current()
  e.mod = m and m.name or "Lunacid Lua"
  content.all[#content.all + 1] = e
  local id = kind == "material" and e.number or key
  local under = by[kind][id]                -- what this one covers comes back with the undo
  by[kind][id] = e
  if under then for i, x in ipairs(content.all) do if x == under then table.remove(content.all, i) break end end end
  core.undo(function()
    by[kind][id] = under
    if under then content.all[#content.all + 1] = under end
    for i, x in ipairs(content.all) do if x == e then table.remove(content.all, i) break end end
  end)
  return e
end

local function thing(kind)
  return function(key, def)
    key = check(kind, key, def)
    if not def.make and not def.base and not (def.blank and kind == "item") then error(key .. " needs base = \"what to copy\" (or make = function)", 2) end
    local e = add(kind, key, def)
    if kind == "weapon" then
      content.text("Weapons/" .. key, e.title)
      for _, d in ipairs{ " details", " Details" } do content.text("Weapon Descriptions/" .. key .. d, e.description) end
    elseif kind == "ring" then
      content.text("Spells/" .. key, e.title)
      content.text("Spell Descriptions/" .. key .. " Details", e.description) content.text("Spells Descriptions/" .. key .. " Details", e.description)
    else
      content.text("Items/" .. key, e.title)
      for _, d in ipairs{ " details", " Details" } do content.text("Item Descriptions/" .. key .. d, e.description) end
    end
    resources.set(folders[kind] .. "/" .. key, function()
      local go
      if def.make then go = def.make()
      elseif def.blank then
        go = GameObject(key)
        GameObject("empty").transform:SetParent(go.transform, false)
        local u = go:AddComponent(Useable_Item)
        u.type = 1 u.effect = "" u.ITM_CAST = "0"
      else
        local from = Resources.Load(folders[kind] .. "/" .. def.base)
        if not from then error("the game has no " .. kind .. " called \"" .. def.base .. "\"", 0) end
        go = Object.Instantiate(from, resources.shelf())
      end
      go.name = key
      go.transform:SetParent(resources.shelf(), false)
      local main = go:GetComponent(class_of[kind])
      if not main then main = go:AddComponent(class_of[kind]) end
      if kind == "weapon" and not def.make and not def.blank then main.UPGRADE = "" end         -- or it would level up into the original's successor
      if kind == "item" then main.ITEM_NAME = key:gsub(" ", "_") end
      content.apply(kind, go, def)
      if def.setup then def.setup(go, main) end
      go:SetActive(true)
      return go
    end)
    return e
  end
end

content.weapon = thing("weapon")
content.ring = thing("ring")
--- Extra for quick items: use = function(item) ... return true end. True means one is used up.
content.item = thing("item")

--- The number of a material: from its name, or as given. The same on every PC.
function content.material_id(name)
  local n = tonumber(name)
  if n then return n end
  for id, e in pairs(by.material) do if e.key:lower() == name:lower() or e.title:lower() == name:lower() then return id end end
  for i = 0, 200 do
    local t = LocalizationManager.GetTranslation("Materials/MAT" .. i)
    if t and t:lower() == name:lower() then return i * 2 end
  end
  return nil
end

function content.material(key, def)
  def = def or {}
  key = check("material", key, def)
  local id = def.number or 1000 + core.hash(2166136261, key:upper()) % 400000 * 2
  if id < 1000 or id % 2 ~= 0 then error("material numbers are even and at least 1000", 2) end
  if by.material[id] and not def.replace then error(key .. " has the same number as " .. by.material[id].key .. ". Give one of them number = ...", 2) end
  def.number = id
  local e = add("material", key, def)
  content.text("Materials/MAT" .. id / 2, e.title)
  content.text("Materials/MAT" .. id / 2 .. "_Details", e.description)
  return e
end

--- Finds a custom thing: content.find("weapon", "STAR RAPIER"), content.find("material", 1234)
function content.find(kind, key)
  if kind == "material" then return by.material[tonumber(key)] or by.material[content.material_id(tostring(key))] end
  return by[kind][key] or by[kind][tostring(key):upper()]
end

--- The name as it's really written, whatever capitals somebody used: "GRAPPLING HOOK" -> "Grappling Hook". The game finds a thing
--- either way, but not its text, so in the inventory it would have no name. nil if there's no such thing.
function content.proper(kind, name)
  if not folders[kind] then return name end
  name = tostring(name)
  if by[kind][name] then return name end
  for k in pairs(by[kind]) do if k:lower() == name:lower() then return k end end
  local there = name ~= "" and not name:find("[/\\]") and Resources.Load(folders[kind] .. "/" .. name)
  return there and there.name or nil
end

--- Changes one of the game's own weapons, rings or items, for everybody who carries it. content.edit("weapon", "RAPIER", { damage = 99 })
function content.edit(kind, key, def)
  resources.set(folders[kind] .. "/" .. key, function(original)
    if not original then error("the game has no " .. kind .. " called " .. key, 0) end
    local go = Object.Instantiate(original, resources.shelf())
    go.name = key
    local main = content.apply(kind, go, def)
    if def.setup then def.setup(go, main) end
    return go
  end)
  if def.name then content.text(({ weapon = "Weapons/", ring = "Spells/", item = "Items/" })[kind] .. key, def.name) end
end

--- All names of a kind: the game's and the mods'.
function content.names(kind)
  local r = {}
  if kind == "material" then
    for i = 1, 60 do local t = LocalizationManager.GetTranslation("Materials/MAT" .. i) if t then r[#r + 1] = t end end
    for _, e in pairs(by.material) do r[#r + 1] = e.title end
    return r
  end
  local seen = {}
  local function add(n) if not seen[n] then seen[n] = true r[#r + 1] = n end end
  for _, o in each(resources.game_all(folders[kind])) do if o:GetComponent(class_of[kind]) then add(o.name) end end
  for _, n in ipairs(resources.names(folders[kind])) do add(n) end
  table.sort(r)
  return r
end

hook.before("Useable_Item", "Use", function(self)
  local e = by.item[(self.ITEM_NAME or ""):gsub("_", " ")]
  if not e or not e.use then return end
  if self.Count > 0 and not ui.typing() and e.use(self, e) then self:TakeOne() end
  return false
end, -500)

--- Gives it to the player, onto a free quick slot if it's an item.
function content.give(kind, key, n)
  local e = content.find(kind, key)
  local name = e and e.key or key
  if kind == "material" and e then name = e.number end
  local ok = game.give(kind, name, n)
  if ok and kind == "item" then game.equip_item(name) end
  return ok
end

-- The game stops halfway through loading a save when something you carry can't be loaded. Leave such things out instead.
hook.before("CONTROL", "EQITEMS", function(c)
  local d, left, lost = c.CURRENT_PL_DATA, {}, false
  for i = 1, 5 do
    local s = d["ITEM" .. i]
    if s and not StaticFuncs.IS_NULL(s) then
      if Resources.Load("ITEMS/" .. game.bare(s)) then left[#left + 1] = s else lost = true print(game.bare(s) .. " can't be loaded, taken off the quick slots") end
    end
  end
  if lost then for i = 1, 5 do d["ITEM" .. i] = left[i] or "" end end
end, 1000)
hook.before("CONTROL", "EQMagic", function(c)
  local d = c.CURRENT_PL_DATA
  for _, k in ipairs{ "MAG1", "MAG2" } do
    if not StaticFuncs.IS_NULL(d[k]) and not Resources.Load("MAGIC/" .. d[k]) then print(d[k] .. " can't be loaded, taken off") d[k] = "" end
  end
end, 1000)
hook["finally"]("CONTROL", "Start", function(c, call)
  if not call.error or c.LOADED then return end
  print("The game had trouble loading this save: " .. call.error)
  c.LOADED = true
end)

-- ---------------------------------------------------------------- things lying around

--- A prefab of something to pick up, for loot, shops and maps. content.pickup("item", "Bomb")
local made = {}
function content.pickup(kind, name, look)
  local k = kind .. "/" .. tostring(name)
  if alive(made[k]) and not look then return made[k] end
  local go = GameObject(tostring(name))
  go.transform:SetParent(resources.shelf(), false)
  local p = go:AddComponent(Item_Pickup_scr)
  p.type = pickups[kind]
  p.Name = tostring(name)
  p.Alt_Name = kind == "material" and tostring(content.material_id(name)) or ""
  local c = go:AddComponent(SphereCollider)
  c.isTrigger = true c.radius = 0.7
  -- what it looks like: the weapon itself, the icon of a ring or item, or a small light
  local turn = GameObject("look")
  turn.transform:SetParent(go.transform, false)
  turn.transform.localPosition = vec(0, 0.45, 0)
  local prefab = folders[kind] and Resources.Load(folders[kind] .. "/" .. name)
  local color = kind == "gold" and "#FFD36B" or "#B9A8FF"
  if look then Object.Instantiate(look, turn.transform)
  elseif kind == "weapon" and prefab then
    for _, r in ipairs(components(prefab, MeshRenderer)) do
      local f = r:GetComponent(MeshFilter)
      if r.enabled and f and f.sharedMesh then
        local part = GameObject("part")
        part.transform:SetParent(turn.transform, false)
        part:AddComponent(MeshFilter).sharedMesh = f.sharedMesh
        part:AddComponent(MeshRenderer).sharedMaterials = r.sharedMaterials
        local size = f.sharedMesh.bounds.size.magnitude
        part.transform.localScale = Vector3.one * (size > 0 and 0.9 / size or 1)
        part.transform.localPosition = f.sharedMesh.bounds.center * -part.transform.localScale.x
      end
    end
  elseif prefab then
    local icon = kind == "ring" and prefab:GetComponent(Magic_scr).ICON or kind == "item" and prefab:GetComponent(Useable_Item).SPR
    if icon then
      local s = turn:AddComponent(SpriteRenderer)
      s.sprite = icon
      turn.transform.localScale = Vector3.one * (0.5 / math.max(0.01, icon.bounds.size.x))
    end
  end
  local l = go:AddComponent(Light)
  l.color = color l.range = 2.5 l.intensity = 1.2
  core.component(turn, { Update = function(self) self.transform:Rotate(0, 70 * Time.deltaTime, 0, "World") end })
  if not look then made[k] = go end
  return go
end

--- Puts one into the level. content.drop("weapon", "STAR RAPIER", vec(0, 1, 0))
function content.drop(kind, name, at) return Object.Instantiate(content.pickup(kind, name), at, Quaternion.identity) end

-- ---------------------------------------------------------------- loot

local loots = {}
--[[ content.loot{ from = "SNAIL", kind = "item", name = "Bomb", chance = 20 }
     from: part of the enemy's or container's name, or nil for everything that drops something.
     chance: weight against what it drops already, whose weights usually add up to 100. ]]
function content.loot(l)
  loots[#loots + 1] = l
  core.undo(function() for i, x in ipairs(loots) do if x == l then table.remove(loots, i) break end end end)
end

local function pathof(t) local s = "" while t do s = t.name .. "/" .. s t = t.parent end return s end
hook.before("Loot_scr", "OnEnable", function(self)
  if #loots == 0 then return end
  local path = pathof(self.transform):lower()
  for _, l in ipairs(loots) do
    if l.from == nil or path:find(l.from:lower(), 1, true) then self:AddLoot(l.object or content.pickup(l.kind, l.name), l.chance or 10) end
  end
end)

-- ---------------------------------------------------------------- shops

local goods = {}
--[[ content.shop{ scene = "HUB_01", shop = 0, kind = "item", name = "Bomb", cost = 40, count = 3 }
     scene and shop (its SHOP_ID) are optional: without them every shop sells it. ]]
function content.shop(s)
  goods[#goods + 1] = s
  core.undo(function() for i, x in ipairs(goods) do if x == s then table.remove(goods, i) break end end end)
end

hook.before("Shop_Inventory", "OnEnable", function(self)
  for _, s in ipairs(goods) do
    if (s.scene == nil or s.scene == game.scene()) and (s.shop == nil or s.shop == self.SHOP_ID) then
      local e = s.kind ~= "gold" and content.find(s.kind, s.name)
      self:AddItem{ item = e and e.key or s.name, alt_name = s.kind == "material" and tostring(content.material_id(s.name)) or "", OBJ = content.pickup(s.kind, e and e.key or s.name), count = clamp(s.count or 1, 1, 9), cost = s.cost or 10, saved_slot = -1, type = s.kind == "weapon" and 0 or s.kind == "ring" and 1 or 2 }
    end
  end
end)

-- ---------------------------------------------------------------- alchemy

local recipes = {}
--[[ content.recipe{ needs = { "Ashes", "Ashes", "Star Iron" }, gives = { "weapon", "STAR RAPIER" } }
     gives can also be a function. Custom things take recipe = { a, b, c } directly. ]]
function content.recipe(r)
  if #r.needs ~= 3 then error("a recipe needs three materials", 2) end
  recipes[#recipes + 1] = r
  core.undo(function() for i, x in ipairs(recipes) do if x == r then table.remove(recipes, i) break end end end)
end

local function needs(list)
  local r = {}
  for i, m in ipairs(list) do r[i] = content.material_id(m) or error("there is no material called " .. tostring(m), 0) end
  return r
end

-- every recipe of the mods, as { numbers, title, give }
local function book()
  local r = {}
  for _, e in ipairs(content.all) do
    if e.recipe then r[#r + 1] = { needs = needs(e.recipe), title = e.title, give = function() content.give(e.kind, e.kind == "material" and e.number or e.key) end } end
  end
  for _, x in ipairs(recipes) do
    local g = x.gives
    r[#r + 1] = { needs = needs(x.needs), title = x.title or (type(g) == "table" and tostring(g[2])) or "Something", give = type(g) == "function" and g or function() content.give(g[1], g[2], g[3]) end }
  end
  return r
end

local function chosen(table_)
  local r = {}
  for _, n in ipairs{ "current_1", "current_2", "current_3" } do if table_[n] ~= -1 then r[#r + 1] = table_[n] end end
  return r
end

local function fits(needed, have)
  local left = copy(needed)
  for _, m in ipairs(have) do
    local i = contains(left, m)
    if not i then return false end
    table.remove(left, i)
  end
  return true
end

hook.after("Alki", "Set", function(self)
  local have = chosen(self)
  if #have == 0 then return end
  for _, r in ipairs(book()) do if fits(r.needs, have) then for _, m in ipairs(r.needs) do self:ADD_ACCEPT(tostring(m)) end end end
end)

hook.before("Alki", "FORGE", function(self, call)
  local have = chosen(self)
  if #have < 3 then return end
  for _, r in ipairs(book()) do
    if fits(r.needs, have) then
      local bag, want = {}, {}
      for _, s in ipairs(game.bag("material")) do bag[tonumber(s:sub(1, -3)) or 0] = tonumber(s:sub(-2)) or 0 end
      for _, m in ipairs(r.needs) do want[m] = (want[m] or 0) + 1 end
      for m, n in pairs(want) do if (bag[m] or 0) < n then return end end
      for _, m in ipairs(r.needs) do self.CON:RemoveMatter(tostring(m)) end
      self.has_made = r.title
      r.give()
      self:Reset()
      call.result = true
      return false
    end
  end
end)

-- ---------------------------------------------------------------- classes on the character screen

local classes = {}
--- content.class{ name = "Hermit", description = "...", level = 5, strength = 8, defense = 8, speed = 12, dexterity = 12, intelligence = 14, resistance = 10 }
function content.class(c)
  classes[#classes + 1] = c
  content.text(c.name, c.name)
  content.text(c.name .. " details", c.description or "")
  core.undo(function() for i, x in ipairs(classes) do if x == c then table.remove(classes, i) break end end end)
end

events.on("sceneLoaded", function()
  if #classes == 0 then return end
  for _, m in each(Resources.FindObjectsOfTypeAll(Menus)) do
    if m.Classes and m.Classes.Length > 0 then
      local l, there = totable(m.Classes), {}
      for _, c in ipairs(l) do there[c.name] = true end
      for _, c in ipairs(classes) do
        if not there[c.name] then
          l[#l + 1] = { name = c.name, desc = c.description or "", LVL = c.level or 5, STR = c.strength or 10, DEF = c.defense or 10, SPD = c.speed or 10, DEX = c.dexterity or 10, INT = c.intelligence or 10, RES = c.resistance or 10 }
        end
      end
      m.Classes = array("Menus+CharClass", l)
    end
  end
end)

-- ---------------------------------------------------------------- enemies and people

--[[ content.enemy("SNAIL", { health = 50, speed = 2, scale = 1.5, tint = "#f00", setup = function(ai) ... end })
     Changes every enemy whose name contains the text, whenever one shows up. ]]
function content.enemy(name, def)
  events.on("enemyStarted", function(ai)
    if not ai.name:lower():find(name:lower(), 1, true) then return end
    for k, v in pairs(def) do
      if k == "health" then ai.health = v ai.health_max = v
      elseif k == "speed" then ai.aggro_run_speed = v
      elseif k == "scale" then ai.transform.localScale = ai.transform.localScale * v
      elseif k == "tint" or k == "texture" then special[k](ai.gameObject, nil, v)
      elseif k ~= "setup" then ai[k] = v end
    end
    if def.setup then def.setup(ai) end
  end)
end

--[[ content.dialog("DEMI", { [3] = "Hello there.", NAME = "Demi the Second" })
     Line numbers as in the npc's LINES. For new branches use events.on("dialogStarted", function(d) ... end)
     and change d.LINES. ]]
function content.dialog(npc, lines)
  for k, v in pairs(lines) do content.text("Dialog/" .. npc .. " " .. tostring(k), v) end
end

-- ---------------------------------------------------------------- saves

local dir = core.config .. "/lua-saves"
local function file(slot) return dir .. "/SAVE_" .. slot .. ".json" end
local bagnames = { weapon = "WEPS", ring = "SPELLS", item = "ITEMS", material = "MATER" }
local slots = { { "WEP1", "weapon" }, { "WEP2", "weapon" }, { "MAG1", "ring" }, { "MAG2", "ring" }, { "ITEM1", "item" }, { "ITEM2", "item" }, { "ITEM3", "item" }, { "ITEM4", "item" }, { "ITEM5", "item" } }
local missing = {}        -- things of mods that aren't there right now: they come back with the mod
local extra = {}          -- what mods keep in the save: extra[mod id] = table
local fresh = {}

local function null(s) return s == nil or StaticFuncs.IS_NULL(s) end
local function custom(kind, s)
  if null(s) then return false end
  if kind == "material" then return #s > 2 and by.material[tonumber(s:sub(1, -3)) or 0] ~= nil end
  return by[kind][game.bare(s)] ~= nil
end

--[[ local data = saved{ visits = 0 }
     A table that belongs to the save file: loaded with it, written with it. ]]
function saved(defaults)
  local m = core.current()
  local id = m and m.id or "core"
  fresh[id] = defaults or {}
  extra[id] = extra[id] or copy(fresh[id])
  return setmetatable({}, { __index = function(_, k) return extra[id][k] end, __newindex = function(_, k, v) extra[id][k] = v end, __pairs = function() return pairs(extra[id]) end })
end

content.save_extra = {}     -- maps.lua hooks in here

hook.before("Save", "SAVE_FILE", function(_, call)
  if call.skip then return end                     -- somebody decided that nothing gets saved
  local d = call.CON and call.CON.CURRENT_PL_DATA
  if not d then return end
  local slot = call.Save_Slot
  local before = { bags = {}, slots = {} }
  local out = { things = {}, slots = {}, data = extra }
  for kind, name in pairs(bagnames) do
    local bag = d[name]
    before.bags[name] = bag
    if bag then
      local n, clean, at, found = bag.Length, array("String", bag.Length), 0, false
      for i = 0, n - 1 do
        local s = bag[i]
        if custom(kind, s) then found = true out.things[#out.things + 1] = { kind, s } else clean[at] = s at = at + 1 end
      end
      if found then d[name] = clean end
    end
  end
  local quick = {}
  for i, s in ipairs(slots) do
    local v = d[s[1]]
    before.slots[i] = v
    if custom(s[2], v) then out.slots[#out.slots + 1] = { i, v } v = "" end
    if i <= 4 then d[s[1]] = v elseif not null(v) then quick[#quick + 1] = v end
  end
  if not null(d.WEP3) then out.third = game.bare(d.WEP3) end          -- the game's file has no place for it
  for i = 1, 5 do d["ITEM" .. i] = quick[i] or "" end            -- the game expects quick slots without holes
  for _, t in ipairs((missing[slot] or {}).things or {}) do out.things[#out.things + 1] = t end
  for _, t in ipairs((missing[slot] or {}).slots or {}) do out.slots[#out.slots + 1] = t end
  for _, f in ipairs(content.save_extra) do if f.saving then f.saving(out, d, call) end end
  call.data.before = before
  if #out.things > 0 or #out.slots > 0 or next(extra) or out.map or out.third or core.exists(file(slot)) then core.write(file(slot), json.encode(out)) end
end, 1000)

hook["finally"]("Save", "SAVE_FILE", function(_, call)
  local b, d = call.data.before, call.CON and call.CON.CURRENT_PL_DATA
  if not b or not d then return end
  for name, bag in pairs(b.bags) do d[name] = bag end
  for i, s in ipairs(slots) do d[s[1]] = b.slots[i] end
end, -1000)

-- The file of the earlier C# version of Lunacid Content.
local function old_file(slot)
  local text = core.read(core.config .. "/LunacidContent/SAVE_" .. slot .. ".txt")
  if not text then return nil end
  local r = { things = {}, slots = {} }
  for _, line in ipairs(lines(text)) do
    local n, s = line:match("^Slot (%d+)=(.+)$")
    if n then r.slots[#r.slots + 1] = { tonumber(n) + 1, s }
    else
      local kind, v = line:match("^(%a+)=(.+)$")
      if kind then r.things[#r.things + 1] = { kind:lower(), v } end
    end
  end
  return r
end

hook.after("Save", "LOAD_FILE", function(_, call)
  local d, slot = call.result, call.Save_Slot
  -- The game reads the file again on every level change and then carries on with what it had in memory. So do we.
  local carrying = (Hold_Data.HD ~= nil and Hold_Data.HD.PLAYER_NAME ~= "") or game.control() ~= nil
  if not carrying then
    for _, k in ipairs(keys(extra)) do extra[k] = nil end
    for id, t in pairs(fresh) do extra[id] = copy(t) end
  end
  missing[slot] = nil
  if not d or d.PLAYER_NAME == "NULL" then return end
  local text = core.read(file(slot))
  local f
  if text then
    local ok, t = pcall(json.decode, text)
    if ok and type(t) == "table" then f = t else print("Couldn't read " .. file(slot)) end
  else f = old_file(slot) end
  if not f then return end
  if type(f.third) == "string" then d.WEP3 = f.third end
  local lost = { things = {}, slots = {} }
  for _, t in ipairs(f.things or {}) do
    local kind, s = t[1], t[2]
    if bagnames[kind] and custom(kind, s) then
      local bag = d[bagnames[kind]]
      for i = 0, bag.Length - 1 do if bag[i] == nil or bag[i] == "" then bag[i] = s break end end
    else lost.things[#lost.things + 1] = t end
  end
  for _, t in ipairs(f.slots or {}) do
    local i, s = t[1], t[2]
    if slots[i] and custom(slots[i][2], s) then
      if i > 4 then for q = 1, 5 do if null(d["ITEM" .. q]) then d["ITEM" .. q] = s break end end
      elseif null(d[slots[i][1]]) then d[slots[i][1]] = s end
    else lost.slots[#lost.slots + 1] = t end
  end
  missing[slot] = lost
  if #lost.things > 0 then print(#lost.things .. " things in this save belong to mods that aren't running. They come back with the mod.") end
  if not carrying then for id, t in pairs(f.data or {}) do
    extra[id] = extra[id] or {}
    for k, v in pairs(t) do extra[id][k] = v end
  end end
  for _, x in ipairs(content.save_extra) do if x.loaded then x.loaded(f, d, slot) end end
end, -900)
