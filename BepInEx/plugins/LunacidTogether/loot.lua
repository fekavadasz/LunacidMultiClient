--[[ One pickup, everybody gets it. Drops are rolled the same on every PC, so the item lying there is the
     same one, and it disappears for all once somebody grabs it. ]]
local loot = {}
local granting = false
local function on() return session.Online and rules.loot end

local function granted(kind, name, alt)
  if kind > 1 and kind ~= 3 then return end
  for _ = 1, kind == 3 and (alt == "BUNDLE" and 10 or alt == "BUNDLE2" and 5) or 1 do events.fire("together.granted", kind, name) end
end

hook.before("Item_Pickup_scr", "OnTriggerEnter", function(item, call)
  if not item.CON or item.DIS or call.other.tag ~= "Player" or granting then return end
  granted(item.type, item.Name, item.Alt_Name)
  if not on() then return end
  local id = world.item_id(item)
  if id ~= 0 then world.taken[id] = true end
  local w = packet():str(world.scene):u32(id):u8(item.type):str(item.Name or ""):str(item.Alt_Name or ""):vec3(item.transform.position)
  -- which slot of the save file remembers this, for friends in another area
  local s = item.SAVED
  w:bool(s ~= nil)
  if s then w:u8(s.Zone):u8(s.Slot):u8(clamp(s.value + 1, 0, 9)) end
  session:Send("loot", w)
end)

local function owned(kind, name, alt)
  if kind > 1 then return false end
  for _, s in each(kind == 0 and game.data().WEPS or game.data().SPELLS) do
    local have = game.bare(s)
    if have ~= "" and (have == name or (kind == 0 and alt ~= "" and have:upper() == alt:upper())) then return true end
  end
  return false
end

local function remember(zone, slot, value)
  local d, key = game.data(), "ZONE_" .. zone
  local s = zone <= 24 and d[key]
  if type(s) ~= "string" or slot < 1 or slot > #s then return end
  if (tonumber(s:sub(slot, slot)) or 0) < value then d[key] = s:sub(1, slot - 1) .. math.floor(value) .. s:sub(slot + 1) end
end

function loot.read(r)
  if not on() or not me() then return end
  local scene, id, kind = r:str(64), r:u32(), r:u8()
  local name, alt, at = r:str(60), r:str(60), r:vec3()
  local zone, slot, value
  if r:bool() then zone, slot, value = r:u8(), r:u8(), r:u8() end
  if kind > 4 or (name == "" and kind ~= 4) or (kind == 2 and not tonumber(name)) or (kind == 4 and not tonumber(alt)) then return end
  local here = scene == world.scene
  if here and id ~= 0 then if world.taken[id] then return end world.taken[id] = true end          -- we both grabbed it at the same moment
  local item = here and world.find_item(id, name, at) or nil
  granting = true
  local ok, e = pcall(function()
    if item then
      item.DIS = true
      if item.SAVED then item.SAVED.value = item.SAVED.value + 1 item.SAVED:Save() zone = nil end
    else
      local go = GameObject("LT_Loot")
      go:SetActive(false)
      item = go:AddComponent(Item_Pickup_scr)
      item.type = kind item.Name = name item.Alt_Name = alt
    end
    if zone then remember(zone, slot, value) end
    granted(kind, name, alt)
    if not owned(kind, name, alt) then item:PlsPICKUP() end          -- picking up a weapon you already have would throw away its level
    Object.Destroy(item.gameObject)
  end)
  granting = false
  if not ok then print("Loot: " .. tostring(e)) end
end

--- The game's own drop roll, except that everyone gets the same dice.
hook.before("Loot_scr", "OnEnable", function(t, call)
  if call.skip then return end
  if not on() or not world.ready() or not t.LOOTS or t.LOOTS.Length == 0 then return end
  local seed = world.loot_seed(t)
  local total, list = 0, totable(t.LOOTS)
  for _, l in ipairs(list) do total = total + l.CHANCE end
  local roll, pick = import("System.Random")(seed % 2147483647):NextDouble() * total, list[1]
  for _, l in ipairs(list) do roll = roll - l.CHANCE if roll <= 0 then pick = l break end end
  if pick.ITEM then
    local made = Object.Instantiate(pick.ITEM, t.transform.position, Quaternion.identity)
    made:SetActive(false)
    made:AddComponent(Place_on_Ground).LOOTED = true
    local item = made:GetComponentInChildren(Item_Pickup_scr, true)
    if item then world.name_item(item, seed) end
    made:SetActive(true)
  end
  return false
end, 100)

return loot
