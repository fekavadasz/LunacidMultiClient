---@meta

-- assets.lua
assets = assets or {}
--- The file is a different one now: the next one who asks gets the new version.
function assets.forget(name) end

--- PNG or JPG. sharp = true keeps pixel art crisp.
function assets.texture(name, sharp) end

--- A sprite from a picture file or a texture.
function assets.sprite(t, sharp) end

--- WAV, OGG or MP3.
function assets.sound(name) end

--- A 3D model (.obj with its .mtl, or .glb) as a prefab. Copy it with Object.Instantiate.
function assets.model(name, shader) end

--- Head and shoulders of a model as a picture, for a character nobody made a portrait of.
function assets.portrait(name, turn) end

--- A Unity asset bundle (made with Unity 2020.3.4f1). bundle:LoadAsset("name")
function assets.bundle(name) end

--- A picture drawn in code: assets.paint(64, 64, function(x, y) return r, g, b, a end), y counts from the bottom.
function assets.paint(w, h, f, sharp) end

--- Plays a sound: assets.play(clip, position or nil, volume, how far it carries)
function assets.play(clip, at, volume, far) end

-- content.lua
content = content or {}
--- content.text("Weapons/RAPIER", "Pointy Thing"). Any text of the game, by its term. Optionally only for one language.
function content.text(term, text, language) end

--- Gives every renderer its own copy of its materials, then calls f(material, renderer) on each.
function content.paint(go, f) end

special = special or {}
--- A second hand, the mirror image of the first: left_hand = { position, rotation }, where that fist is, seen from the right one.
function special.left_hand(go, _, v) end

function special.tint(go, _, v) end

function special.texture(go, _, v) end

function special.scale(go, _, v) end

function special.icon(_, main, v) end

function special.model(go, _, v) end

--- Applies { damage = 5, tint = "#fff", ANY_FIELD = value } to a weapon, ring or item prefab.
function content.apply(kind, go, values) end

--- The number of a material: from its name, or as given. The same on every PC.
function content.material_id(name) end

function content.material(key, def) end

--- Finds a custom thing: content.find("weapon", "STAR RAPIER"), content.find("material", 1234)
function content.find(kind, key) end

--- The name as it's really written, whatever capitals somebody used: "GRAPPLING HOOK" -> "Grappling Hook". The game finds a thing
--- either way, but not its text, so in the inventory it would have no name. nil if there's no such thing.
function content.proper(kind, name) end

--- Changes one of the game's own weapons, rings or items, for everybody who carries it. content.edit("weapon", "RAPIER", { damage = 99 })
function content.edit(kind, key, def) end

--- All names of a kind: the game's and the mods'.
function content.names(kind) end

--- Gives it to the player, onto a free quick slot if it's an item.
function content.give(kind, key, n) end

function content.pickup(kind, name, look) end

--- Puts one into the level. content.drop("weapon", "STAR RAPIER", vec(0, 1, 0))
function content.drop(kind, name, at) end

function content.loot(l) end

function content.shop(s) end

function content.recipe(r) end

--- content.class{ name = "Hermit", description = "...", level = 5, strength = 8, defense = 8, speed = 12, dexterity = 12, intelligence = 14, resistance = 10 }
function content.class(c) end

function content.enemy(name, def) end

function content.dialog(npc, lines) end

function saved(defaults) end

-- events.lua
events = events or {}
function events.on(name, fn, order) end

function events.once(name, fn, order) end

--- Names of all events the core knows, for the curious.
function events.known() end

-- game.lua
game = game or {}
--- The game's CONTROL object while a save is being played, otherwise nil.
function game.control() end

--- Player_Control_scr, or nil in menus.
function game.player() end

--- PlayerData: stats, bags, gold. What gets saved.
function game.data() end

function game.scene() end

function game.playing() end

--- "RAPIER07" is a rapier at level 7, "Bomb12" twelve bombs: this gives the name alone.
function game.bare(s) end

--- What's in a bag: game.bag("weapon") -> {"RAPIER07", ...}
function game.bag(kind) end

function game.has(kind, name) end

--- game.give("weapon", "RAPIER"), game.give("item", "Bomb", 5), game.give("gold", 100), game.give("material", 12)
function game.give(kind, name, n) end

--- Puts a quick item on the first free slot. game.equip("item", "Bomb")
function game.equip_item(name) end

function game.teleport(p, yaw) end

function game.heal(share) end

function game.hurt(amount, element) end

--- The game's own message at the bottom of the screen.
function game.message(text) end

--- Goes to a level by name, the way the game does it. game.go("HUB_01", vec(0, 1, 0), 90)
function game.go(level, at, yaw) end

--- Everything of a kind in the level. game.all("AI_simple")
function game.all(kind) end

--- What the player looks at: hit or nil. Players, enemies and walls count, triggers don't.
function game.look(distance, mask) end

--- One of the game's effects: game.effect("IMPACTS/IMPACT_METAL", position)
function game.effect(path, at, rot, parent) end

-- maps.lua
maps = maps or {}
--- Name of the custom map you're in, or nil.
function maps.current() end

function maps.add(name, def) end

--- Goes there. Also works for the game's own levels.
function maps.go(name, at, yaw) end

--- For whoever has put the character into Hold_Data already: opens a map or a level, nothing else.
function maps.load(name) end

function maps.gate(d) end

-- prelude.lua
function vec(x, y, z) end

function clamp(v, a, b) end

function lerp(a, b, t) end

function round(v, step) end

--- Slides v towards goal by at most step.
function approach(v, goal, step) end

--- Deep copy of a plain table.
function copy(t) end

function contains(list, x) end

function filter(list, f) end

function map(list, f) end

function keys(t) end

function count(t) end

function trim(s) end

function split(s, sep) end

--- The lines of a text as a list.
function lines(s) end

--- A list of the game (array, List) as a Lua table that starts at 1.
function totable(list) end

--- class() or class(parent). Class(...) makes an object and calls object:init(...).
function class(parent) end

--- "a/b/c.txt" -> "a/b", "c.txt"
function splitpath(p) end

--- All components of a kind in an object and its children.
function components(o, kind, hidden) end

hook = hook or {}
--- hook.replace(class, name, function(self, call) return result end)
function hook.replace(cls, name, a, b) end

function config(defaults, file) end

--- Reads a BepInEx .cfg file: read_cfg("x.cfg").Section.Key, all as text. Nil if there is none.
function read_cfg(name) end

-- widgets.lua
ui = {}
---@class Page
local g = {}
events = {} hook = {} mods = {} json = {} resources = {} core = {}
---@param name string
---@param f function
---@param order? number
function events.on(name, f, order) end
function events.once(name, f, order) end
function events.fire(name, ...) end
---@param class string
---@param method string
---@param f fun(self: any, call: table): any
---@param order? number
function hook.before(class, method, f, order) end
function hook.after(class, method, f, order) end
function hook.replace(class, method, f) end
---@param id string
function mods.get(id) end
---Turns a mod on or off, also after the next start. A moment later. false: no such mod, or part of the client
---@return boolean
function mods.set(id, on) end
---Starts a mod again from its files
---@return boolean
function mods.restart(id) end
---{ id, name, version, author, description, running, off, own, error, folder } of every mod
function mods.list() end
function after(seconds, f, real) end
function every(seconds, f, real) end
function start(f, ...) end
function wait(x) end
function alive(x) end
function each(list) end
function is(x, class) end
function typeof(x) end
function import(name) end
function array(class, x) end
function list(class, x) end
function members(x) end
function generic(object, name, types, ...) end
function json.encode(x, pretty) end
function json.decode(s) end
function resources.set(path, thing) end
function resources.original(path) end
function core.component(object, functions) end
function core.read(path) end
function core.write(path, text) end
function core.files(folder, pattern) end
function core.undo(f) end
---what a model's materials are made of; look = { metal, gloss, reflect, pulse, glass 0..1, glow = "#FF8040", strength 0..8 }
---@return number parts
function core.dress(model, word, look) end
mod = { id = "", name = "", version = "", folder = "" }
function mod.path(file) end
function mod.read(file) end
content.weapon = function(key, def) end
content.ring = function(key, def) end
content.item = function(key, def) end
function g:text(...) end
function g:note(...) end
function g:title(...) end
function g:space(...) end
function g:line(...) end
function g:button(...) end
function g:tabs(...) end
function g:toggle(...) end
function g:choice(...) end
function g:dropdown(...) end
function g:slider(...) end
function g:picker(r, g, b) end
function g:input(...) end
function g:log(...) end
function g:edit(...) end
function g:row(...) end
function g:card(...) end
function g:scroll(...) end
function g:item(...) end
function g:picture(...) end
function g:grid(...) end
function g:colors(...) end
function g:disabled(...) end
function g:tip(...) end
function g:place(...) end
function g:screen(...) end
function g:page_height(...) end
function g:width(...) end
function g:frame(...) end
function g:plate(...) end
function g:measure(...) end
function g:gem(...) end
function g:bar(...) end
function g:rect(...) end
function g:write(...) end
function g:image(...) end
function g:spin(...) end
function g:alpha(...) end
function ui.window(...) end
function ui.hud(...) end
function ui.toast(...) end
function ui.open(...) end
function ui.typing(...) end
function ui.capture(...) end
function ui.over(...) end
function ui.pointer(...) end
function ui.close(...) end
function ui.size(...) end
function ui.copy(...) end
function ui.free_mouse(...) end
function ui.plain(...) end
function ui.tags(...) end
function ui.color(...) end
function ui.paste(...) end
function ui.theme(...) end
