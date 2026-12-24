-- The running game: where the player is, what they carry, and shortcuts for common wishes.
game = {}

local con
local nextLook, seen = 0, nil

--- The game's CONTROL object while a save is being played, otherwise nil.
function game.control() if alive(con) then return con end con = nil return nil end
--- Player_Control_scr, or nil in menus.
function game.player() local c = game.control() return c and c.PL end
--- PlayerData: stats, bags, gold. What gets saved.
function game.data() local c = game.control() return c and c.CURRENT_PL_DATA end
function game.scene() return SceneManager.GetActiveScene().name end
function game.playing() local c = game.control() return c ~= nil and c.LOADED and c.Current_Gameplay_State == 0 end

events.on("sceneLoaded", function(_, _, additive) if not additive then con = nil end end, -1000)
events.on("update", function()
  if con ~= nil and alive(con) then return end
  con = nil
  if Time.unscaledTime < nextLook then return end
  nextLook = Time.unscaledTime + 0.25
  local c = Object.FindObjectOfType(CONTROL)
  if not c or not c.PL or not c.CURRENT_PL_DATA then seen = nil return end
  seen = seen or Time.unscaledTime
  -- LOADED comes last in the game's own loading. If something in there went wrong it never comes, so don't wait for it forever.
  if not c.LOADED and Time.unscaledTime - seen < 5 then return end
  if not c.LOADED then print("The game didn't finish loading properly, carrying on without") c.LOADED = true end
  seen = nil
  con = c
  events.fire("playerReady", c.PL, c)       -- the main menu has a CONTROL too, but nobody in it
end, -1000)

--- "RAPIER07" is a rapier at level 7, "Bomb12" twelve bombs: this gives the name alone.
function game.bare(s)
  if s == nil or StaticFuncs.IS_NULL(s) then return "" end
  return trim((split(s, "|")[1]:gsub("%d", "")))
end

local bags = { weapon = "WEPS", ring = "SPELLS", item = "ITEMS", material = "MATER" }
local kinds = { weapon = 0, ring = 1, gold = 2, item = 3, material = 4 }

--- What's in a bag: game.bag("weapon") -> {"RAPIER07", ...}
function game.bag(kind) local r = {} for _, s in each(game.data()[bags[kind]]) do if s and not StaticFuncs.IS_NULL(s) then r[#r + 1] = s end end return r end

function game.has(kind, name) for _, s in ipairs(game.bag(kind)) do if game.bare(s):lower() == tostring(name):lower() or (kind == "material" and s:sub(1, -3) == tostring(name)) then return true end end return false end

--- game.give("weapon", "RAPIER"), game.give("item", "Bomb", 5), game.give("gold", 100), game.give("material", 12)
function game.give(kind, name, n)
  local c = game.control()
  if not c then return false end
  name = content and content.proper and content.proper(kind, name) or name
  if (kind == "weapon" or kind == "ring") and game.has(kind, name) then return false end      -- picking up a weapon again would reset its level
  if kind == "item" then
    -- what was just taken off is still in the hands until the next picture, and the game would count on that and trip over it
    local d, held = game.data(), tostring(name):gsub(" ", "_")
    for _, i in each(c.EQ_ITEMS) do if i and i.ITEM_NAME == held and game.bare(d["ITEM" .. (i.slot + 1)]):gsub(" ", "_") ~= held then i.ITEM_NAME = "-" end end
  end
  for _ = 1, (kind == "item" or kind == "material") and (n or 1) or 1 do
    local go = GameObject("LL_Gift") go:SetActive(false)
    local p = go:AddComponent(Item_Pickup_scr)
    p.type = kinds[kind] p.Name = tostring(name) p.Alt_Name = kind == "material" and tostring(content and content.material_id(name) or name) or ""
    p:PlsPICKUP()
    Object.Destroy(go)
  end
  return true
end

--- Puts a quick item on the first free slot. game.equip("item", "Bomb")
function game.equip_item(name)
  local c, d = game.control(), game.data()
  if not c then return false end
  local stack, free
  for _, s in each(d.ITEMS) do if s and game.bare(s) == name then stack = s end end
  for i = 1, 5 do local s = d["ITEM" .. i] if game.bare(s) == name then return true end if not free and StaticFuncs.IS_NULL(s) then free = i end end
  if not stack or not free then return false end
  d["ITEM" .. free] = stack
  d.ITM_SLOTT = free - 1
  if c.Current_Gameplay_State == 0 then c:EQITEMS() end
  return true
end

function game.teleport(p, yaw)
  local me = game.player()
  if not me then return end
  me.transform.position = p
  if yaw then me.ROT = Vector3(me.ROT.x, yaw, 0) me.transform.rotation = Quaternion.Euler(0, yaw, 0) end
  if me.BODY then me.BODY.velocity = Vector3.zero end
  -- the game draws you between two physics steps; without this you'd slide across the map
  for _, i in ipairs(components(me, InterpolationObjectController)) do i:ResetTransforms() end
  local feet = me:GetComponent(Player_Feet)
  if feet then feet.fall_dist = p.y end
end

function game.heal(share) local c, d = game.control(), game.data() if c then d.PLAYER_H = math.min(c.PLAYER_MAX_HP, d.PLAYER_H + c.PLAYER_MAX_HP * (share or 1)) d.PLAYER_B = d.PLAYER_H end end
function game.hurt(amount, element) local p = game.player() if p then p:Hurt(Vector2(amount, element or 0)) end end
--- The game's own message at the bottom of the screen.
function game.message(text) local c = game.control() if c and c.PAPPY then c.PAPPY:POP(text, 1, 0) end end

--- Goes to a level by name, the way the game does it. game.go("HUB_01", vec(0, 1, 0), 90)
function game.go(level, at, yaw)
  local c, d = game.control(), game.data()
  if d then
    if at then d.POS_X = at.x == 0 and 0.01 or at.x d.POS_Y = at.y d.POS_Z = at.z d.ROT = yaw or 0 else d.POS_X = 0 end          -- 0: where the level itself puts you
    c.PL.GOD = true
    Hold_Data.HD = d
  end
  SceneManager.LoadScene(level)
end

--- Everything of a kind in the level. game.all("AI_simple")
function game.all(kind) return totable(Object.FindObjectsOfType(kind)) end

--- What the player looks at: hit or nil. Players, enemies and walls count, triggers don't.
function game.look(distance, mask)
  local cam = Camera.main
  if not cam then return nil end
  local ok, hit = Physics.Raycast(cam.transform.position, cam.transform.forward, distance or 100, mask or -1029, "Ignore")
  if ok then return hit end
end

--- One of the game's effects: game.effect("IMPACTS/IMPACT_METAL", position)
function game.effect(path, at, rot, parent)
  local p = Resources.Load(path)
  if not p then return nil end
  return Object.Instantiate(p, at or Vector3.zero, rot or Quaternion.identity, parent)
end
