-- Things that happen in the game, as events. The hook behind each one is only placed when somebody listens.

local plain = events.on
local once = events.once
local fire = events.fire

local function flesh(o) return o and alive(o) and o.gameObject end

local sources = {
  -- the player
  playerReady   = false, -- fired by game.lua: (player, control)
  playerHurt    = function() hook.before("Player_Control_scr", "Hurt", function(self, call)
                    local r = fire("playerHurt", self, call.damage.x, call.damage.y, call)       -- return a number to change the damage, false to stop it
                    if r == false then return false end
                    if type(r) == "number" then call.damage = Vector2(r, call.damage.y) end
                  end) end,
  playerDied    = function() hook.before("Player_Control_scr", "Die", function(self) return fire("playerDied", self) end) end,
  playerJump    = function() hook.before("Player_Control_scr", "OnJump", function(self) return fire("playerJump", self) end) end,
  -- fighting
  weaponFire    = function() hook.before("Weapon_scr", "OnFire", function(self, call) return fire("weaponFire", self, call.state) end) end,
  weaponAttack  = function() hook.before("Weapon_scr", "Attack", function(self) return fire("weaponAttack", self) end) end,
  spellCast     = function() hook.before("Magic_scr", "Cast", function(self) return fire("spellCast", self) end) end,
  enemyStarted  = function() hook.after("AI_simple", "Start", function(self) fire("enemyStarted", self) end) end,
  enemyHurt     = function() hook.before("AI_simple", "Hurt", function(self, call)
                    local r = fire("enemyHurt", self, call.damage)
                    if r == false then return false end
                    if type(r) == "number" then call.damage = r end
                  end) end,
  enemyDied     = function() hook.before("AI_simple", "Die", function(self) return fire("enemyDied", self) end) end,
  enemyAlerted  = function() hook.before("AI_simple", "FoundPlayer", function(self) return fire("enemyAlerted", self) end) end,
  objectHurt    = function() hook.before("OBJ_HEALTH", "Hurt", function(self, call) return fire("objectHurt", self, call.damage.x, call.damage.y) end) end,
  objectBroken  = function() hook.before("OBJ_HEALTH", "Die", function(self) return fire("objectBroken", self) end) end,
  -- things
  itemUsed      = function() hook.before("Useable_Item", "Use", function(self) return fire("itemUsed", self) end) end,
  pickup        = function() hook.before("Item_Pickup_scr", "Pickup", function(self) return fire("pickup", self, self.type, self.Name) end) end,
  lootRolled    = function() hook.before("Loot_scr", "OnEnable", function(self) return fire("lootRolled", self) end) end,
  -- the world
  levelLeaving  = function() hook.before("GOTO_LEVEL", "OnEnable", function(self) return fire("levelLeaving", self, self.LVL) end) end,
  shopOpened    = function() hook.after("Shop_Inventory", "OnEnable", function(self) fire("shopOpened", self) end) end,
  alchemyOpened = function() hook.after("Alki", "OnEnable", function(self) fire("alchemyOpened", self) end) end,
  dialogStarted = function() hook.after("Dialog", "OnEnable", function(self) fire("dialogStarted", self) end) end,
  menuOpened    = function() hook.after("CONTROL", "OpenMenu", function(self) fire("menuOpened", self) end) end,
  -- more of the player
  weaponBlock   = function() hook.before("Weapon_scr", "Block", function(self, call) return fire("weaponBlock", self, call.stage) end) end,
  weaponSwapped = function() hook.after("CONTROL", "OnSwap", function(self) fire("weaponSwapped", alive(self.EQ_WEP) and self.EQ_WEP or nil) end) end,
  ringsChanged  = function() hook.after("CONTROL", "EQMagic", function(self) fire("ringsChanged", self.CURRENT_PL_DATA.MAG1, self.CURRENT_PL_DATA.MAG2) end) end,
  nextItem      = function() hook.after("CONTROL", "OnNextITEM", function() fire("nextItem") end) end,
  xpGained      = function() hook.before("CONTROL", "GiveXP", function(_, call)
                    local r = fire("xpGained", call.LEVELED_XP)                                   -- return a number to change it, false for none
                    if r == false then return false end
                    if type(r) == "number" then call.LEVELED_XP = math.floor(r) end
                  end) end,
  statsChanged  = function() hook.after("CONTROL", "SkillSet", function() fire("statsChanged") end) end,
  refilled      = function() hook.after("CONTROL", "Refill", function(_, call) fire("refilled", call.which) end) end,
  lunacyChanged = function() hook.before("CONTROL", "Luna", function(_, call) return fire("lunacyChanged", call.value) end) end,
  poisoned      = function() hook.before("Player_Poison", "Harm", function(_, call) return fire("poisoned", call.type, call.duration) end) end,
  interact      = function() hook.before("Player_Control_scr", "OnActivate", function(self) return fire("interact", self) end) end,
  landed        = function() hook.after("Player_Feet", "Fall", function(self) fire("landed", self) end) end,
  -- doors, machines, places
  doorUsed      = function() hook.before("Door_scr", "ACT", function(self) return fire("doorUsed", self) end) hook.before("ST_DOOR", "ACT", function(self) return fire("doorUsed", self) end) end,
  buttonPressed = function() hook.before("Act_Button_scr", "ACT", function(self) return fire("buttonPressed", self) end) end,
  platePressed  = function() hook.before("Pressure_Plate", "Press", function(self) return fire("platePressed", self) end) end,
  elevatorMoved = function() hook.before("Elevator_Control", "GO", function(self) return fire("elevatorMoved", self) end) end,
  secretFound   = function() hook.before("False_Wall_scr", "ACT", function(self) return fire("secretFound", self) end) end,
  portalUsed    = function() hook.before("Teleport_scr", "ACT", function(self) return fire("portalUsed", self) end) end,
  boatStarted   = function() hook.before("Boat_Ride", "Begin", function(self) return fire("boatStarted", self) end) end,
  fountainUsed  = function() hook.before("Fountain", "ACT", function(self) return fire("fountainUsed", self) end) end,
  keyUsed       = function() hook.before("KeyTrigger", "SUCC", function(self) return fire("keyUsed", self) end) end,
  loreRead      = function() hook.before("LoreBlock", "ACT", function(self) return fire("loreRead", self) end) end,
  -- people, bosses, trade
  npcTalked     = function() hook.before("NPC_Dialog", "ACT", function(self) return fire("npcTalked", self) end) end,
  dialogLine    = function() hook.before("Dialog", "Speak", function(self) return fire("dialogLine", self) end) end,
  dialogYes     = function() hook.before("Dialog", "Yes", function(self) return fire("dialogYes", self) end) end,
  dialogNo      = function() hook.before("Dialog", "SayNo", function(self) return fire("dialogNo", self) end) end,
  dialogEnded   = function() hook.after("Dialog", "Bye", function(self) fire("dialogEnded", self) end) end,
  bossStarted   = function() hook.before("Boss", "GO", function(self) return fire("bossStarted", self) end) end,
  bossPhase     = function() hook.after("BOSS_bar", "ChangePhase", function(self) fire("bossPhase", self) end) end,
  bossEnded     = function() hook.after("Boss", "End", function(self) fire("bossEnded", self) end) end,
  shopBuy       = function() hook.before("Shop_Inventory", "Buy", function(self, call) return fire("shopBuy", self, call.which) end) end,
  shopClosed    = function() hook.after("Shop_Inventory", "Close", function(self) fire("shopClosed", self) end) end,
  forged        = function() hook.after("Alki", "FORGE", function(self, call) if call.result then fire("forged", self, self.has_made) end end) end,
  fishCaught    = function() hook.after("Fishing", "WinFish", function(self) fire("fishCaught", self) end) end,
  fishLost      = function() hook.after("Fishing", "LostFish", function(self) fire("fishLost", self) end) end,
  companionHurt = function() hook.before("AI_companion", "HURT", function(self, call) return fire("companionHurt", self, call.damage) end) end,
  companionDied = function() hook.before("AI_companion", "Die", function(self) return fire("companionDied", self) end) end,
  gameMessage   = function() hook.before("POP_text_scr", "POP", function(_, call) return fire("gameMessage", call.texty) end) end,
  -- saving
  saving        = function() hook.before("Save", "SAVE_FILE", function(_, call) fire("saving", call.CON, call.Save_Slot) end) end,
  loaded        = function() hook.after("Save", "LOAD_FILE", function(_, call) fire("loaded", call.result, call.Save_Slot) end) end,
}

local placed = {}
local function place(name)
  if placed[name] or not sources[name] then return end
  placed[name] = true
  core.forever(sources[name])               -- whoever listens first may leave again, the others still want to hear it
end

function events.on(name, fn, order) place(name) return plain(name, fn, order) end
function events.once(name, fn, order) place(name) return once(name, fn, order) end

--- Names of all events the core knows, for the curious.
function events.known()
  local r = keys(sources)
  for _, n in ipairs{ "update", "lateUpdate", "fixedUpdate", "gui", "sceneLoaded", "sceneUnloaded", "modsLoaded", "focus", "quit" } do r[#r + 1] = n end
  table.sort(r)
  return r
end
