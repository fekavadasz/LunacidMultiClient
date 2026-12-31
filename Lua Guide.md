# Lunacid Lua

Mods for Lunacid as plain text. A mod is a folder with two files, and changes show up in the running game without a restart.

## Your first mod

Make a folder in `BepInEx/plugins`, for example `MyMod`, with these two files.

**mod.json**
```json
{
  "id": "me.mymod",
  "name": "My Mod",
  "version": "1.0.0",
  "author": "Me",
  "description": "What it does",
  "main": "main.lua"
}
```

**main.lua**
```lua
print("Hello from " .. mod.name)

events.on("playerJump", function(player)
  player.jumpHeight = 6          -- moon boots
end)
```

Start the game, press **F1**. Your mod is in the list. Change something in `main.lua`, press **Restart** beside it, done. The **Console** tab shows what your mod prints and every error with its line, the newest at the bottom. Mark text with the mouse and copy it with Ctrl+C, a right click copies a whole line. To try something out, write it into `main.lua` and press **Restart**:

```lua
game.give("weapon", "RAPIER")
print(game.player().transform.position)
```

### mod.json

| Field | Meaning |
|---|---|
| `id` | Unique, never changes. Settings are saved under it. |
| `name`, `version`, `author`, `description` | Shown in F1 |
| `main` | The file to run, `main.lua` if left out |
| `depends` | `["other.id"]`: won't start without these |
| `after` | `["other.id"]`: start after these if they're there |
| `enabled` | `false` switches it off and hides it from F1. The switch in F1 is the easier way |

A mod can have more files: `require "stuff.enemies"` runs `stuff/enemies.lua` once and returns what it returned. What `main.lua` returns is what other mods get from `mods.get("your.id")`. Each mod has its own global variables, so two mods never get in each other's way.

The switch beside a mod in F1 turns it off, also after the next start of the game, until somebody turns it on again. Mods that `depends` on it stop with it. For scripts: `mods.set("your.id", false)`, `mods.restart("your.id")`, `mods.list()`. The first two do it a moment later and return `false` for what's part of the client.

A BepInEx plugin written in C# can run a Lua file too: `LunacidLua.Core.RunFile(this, "script.lua")`, next to its DLL. `LunacidLua.Core.Embed(this)` runs whole mods that are inside the DLL, as resources called `mods/NAME/mod.json`, `mods/NAME/main.lua` and so on.

## How your files are read and run

1. BepInEx starts `LunacidLua.dll`. That creates one Lua machine (MoonSharp, a Lua written in C#) inside the game and
   gives it the core's functions. A name nobody defined, like `Player_Control_scr` or `Rigidbody`, is looked up among the
   game's classes.
2. It looks for every `mod.json` below `BepInEx/plugins` and sorts them, so a mod starts after what it `depends` on.
3. Each mod gets its own table of globals. It sees everything in the core, but its own globals can't get in another mod's way.
4. `main.lua` is read as text, compiled in memory and run once, top to bottom. Nothing is written to disk. That one run
   *registers* things: hooks, events, timers, menus, items.
5. From then on the core calls your functions: 60 times a second for `update`, or whenever the game is about to run a
   method you hooked. When you touch an object of the game, a bridge turns it into the real C# object and back.
6. An error stops only that one call. It's written to F1 with file and line, the game carries on.
7. Everything a mod registered is remembered. **Reload all mods** in F1 undoes it all and reads the files again. It asks first: on a server it disconnects you, in the story it says what can get lost. The switch and **Restart** beside each mod do the same for that one alone.

## Talking to the game

Every class of the game and of Unity is there under its own name. Private things too. **Game classes.html** next to this guide lists them all, with a search box.

```lua
local p = game.player()              -- a Player_Control_scr
p.speed = 8                          -- read and change any field
p:Hurt(Vector2(10, 0))               -- call functions with a colon
Time.timeScale = 0.5                 -- static things with a dot
local go = GameObject("thing")       -- call a class to make one
go:AddComponent(Light).color = "#ff8800"
```

- **Colon or dot:** `object:Function()` for objects, `Class.Function()` for classes.
- **Numbers in lists of the game start at 0**, Lua's own tables at 1. `each(list)` walks through the game's lists, `totable(list)` copies one into a Lua table.
- **Tables turn into what's needed:** `{1, 2, 3}` for a Vector3, `"#ff0000"` for a color, `"Point"` for an enum value, `{ item = "Bomb", cost = 5 }` for a struct, a function for a callback.
- **`out` values come back as extra results:** `local hit, info = Physics.Raycast(from, dir, 100)`
- **Structs are copies.** To change one inside a list, take it out, change it, put it back: `local l = t.LOOTS[0]  l.CHANCE = 50  t.LOOTS[0] = l`
- **Things that got destroyed are nil.** For something you kept in a variable use `alive(x)`.
- `import("Full.Name")` gets a class whose short name is taken twice, for example `import("System.Random")`.
- `generic(object, "Get", "Single")` calls a generic function, `list("GameObject")` and `array("String", 5)` make the game's own lists.
- `is(x, AI_simple)`, `typeof(x)` and `members(x)` tell you what something is and has.

Lua's text patterns have a limit of about 200 characters per match here. For longer text use `split`, `lines` and `string.find(s, x, 1, true)`.

## Hooks: change what any function does

```lua
hook.before("AI_simple", "Hurt", function(enemy, call)
  call.damage = call.damage * 2                  -- change an argument, by name or number: call[1]
end)

hook.after("StaticFuncs", "calcStat", function(_, call)
  call.result = call.result * 1.5                -- change what comes back
end)

hook.before("Player_Control_scr", "Die", function(player)
  return false                                   -- the original doesn't run
end)

hook.replace("GOTO_LEVEL", "OnEnable", function(self, call)
  print("nope")                                  -- instead of the original
end)
```

| `call.` | |
|---|---|
| `[1]`, `[2]`, `name` | The arguments. Can be changed in `before`. |
| `result` | What the function returns. In `before`, set it and return `false`. |
| `ran` | In `after`: did the original run? |
| `skip` | Did another mod already stop it? |
| `data` | A table to carry something from `before` to `after` |
| `original(...)` | Call the original yourself |

- `hook.finally` runs even if the function crashed.
- Two functions with the same name? Say which: `hook.before("Physics", "Raycast", {"Vector3", "Vector3", "Single"}, f)`
- The last argument is the order, lower runs first: `hook.before(class, name, f, -100)`
- Every hook returns a handle: `h.remove()`. Reloading removes them by itself.
- Properties are functions called `get_name` and `set_name`.
- What can't be hooked: functions inside Unity's engine itself, functions without code of their own, and generic ones.

## Events: the common hooks, ready to use

`events.on(name, function, order)` and `events.once(...)`. Where it says *stoppable*, return `false` to stop it.

| Event | You get | |
|---|---|---|
| `playerReady` | player, control | A save finished loading or you entered a level |
| `playerHurt` | player, amount, element | Return a number to change the damage. Stoppable |
| `playerDied`, `playerJump` | player | Stoppable |
| `weaponFire` | weapon, state | 0 = pressed, 1 = let go. Stoppable |
| `weaponAttack`, `spellCast` | weapon / ring | Stoppable |
| `enemyStarted` | enemy | One appeared |
| `enemyHurt` | enemy, amount | Return a number to change it. Stoppable |
| `enemyDied`, `enemyAlerted` | enemy | Stoppable |
| `objectHurt`, `objectBroken` | object | Barrels, doors, limbs. Stoppable |
| `itemUsed` | item | A quick item. Stoppable |
| `pickup` | pickup, type, name | Stoppable |
| `lootRolled` | loot table | Before it drops something. Stoppable |
| `levelLeaving` | GOTO_LEVEL, name | Stoppable |
| `shopOpened`, `alchemyOpened`, `dialogStarted`, `menuOpened` | the object | |
| `saving`, `loaded` | control, slot / data, slot | |
| `sceneLoaded` | scene, name, additive | Before the level's things start |
| `mapLoaded` | map | A custom map is built |
| `update`, `lateUpdate`, `fixedUpdate` | seconds since the last one | Every frame / physics step |
| `modsLoaded`, `focus`, `gui`, `quit` | | |

Your own: `events.fire("me.something", 1, 2)`. Other mods listen with `events.on("me.something", ...)`.

### Time

```lua
after(2, function() print("two seconds later") end)
local t = every(0.5, function() end)     t.remove()
start(function()
  wait(1)                                       -- seconds
  wait()                                        -- one frame
  wait(function() return game.playing() end)    -- until it's true
end)
```
`after` and `every` take `true` as third argument to go on while the game is paused.

What each one is good for, with an example, is in *Every event, one by one*.

## The running game: `game`

| | |
|---|---|
| `game.player()`, `game.control()`, `game.data()` | Player, the game's CONTROL, and everything that gets saved. Nil in menus |
| `game.playing()`, `game.scene()` | |
| `game.give("weapon", "RAPIER")` | Also `"ring"`, `"item"`, `"material"`, `"gold"`, with an amount as third argument |
| `game.has(kind, name)`, `game.bag(kind)` | |
| `game.teleport(vec(0, 1, 0), 90)` | |
| `game.go("HUB_01", vec(0, 1, 0), 90)` | To another level |
| `game.heal(0.5)`, `game.hurt(10)`, `game.message("Hi")` | |
| `game.all("AI_simple")` | Everything of a class in the level |
| `game.look(20)` | What the player looks at: `.collider`, `.point`, `.normal` |
| `game.effect("IMPACTS/IMPACT_METAL", position)` | |

## New things: `content`

```lua
content.material("Star Iron", { description = "Still warm from the fall." })

content.weapon("STAR RAPIER", {
  base = "RAPIER",                       -- what to copy
  name = "Star Rapier", description = "Light as a thought.",
  damage = 14, reach = 3.5, cooldown = 0.35, charge_speed = 2, guard = 0.4, element = "Light",
  tint = "#9FC8FF", scale = 1.1,         -- or texture = "blade.png", model = "blade.glb"
  recipe = { "Star Iron", "Star Iron", "Star Iron" },
  setup = function(prefab, weapon) weapon.WEP_BACKSTEP = 0 end,
})

content.ring("STAR FLARE", { base = "FLAME FLARE", damage = 12, cost = 8, hold_time = 0.5, element = "Ice", color = "#9FC8FF", icon = "flare.png" })

content.item("Feather Tea", {
  base = "Bomb", icon = "tea.png",
  use = function(item) game.heal(0.5) return true end,      -- true = one is used up
})
```

Names can't contain digits, `|`, `/` or `_`, because the game keeps levels and counts there. Besides the readable names any field of `Weapon_scr`, `Magic_scr` or `Useable_Item` works.

| | |
|---|---|
| `content.give("weapon", "STAR RAPIER")` | Into the bag, quick items onto a free slot |
| `content.edit("weapon", "RAPIER", { damage = 99 })` | Change one of the game's own |
| `content.recipe{ needs = {a, b, c}, gives = {"item", "Bomb", 5} }` | `gives` can be a function |
| `content.loot{ from = "MUMMY", kind = "item", name = "Bomb", chance = 20 }` | `from`: part of the enemy's or chest's name, or left out for all |
| `content.shop{ scene = "HUB_01", kind = "weapon", name = "STAR RAPIER", cost = 300 }` | |
| `content.drop("ring", "STAR FLARE", position)` | Lying in the level. `content.pickup(kind, name)` is the prefab |
| `content.class{ name = "Hermit", description = "", level = 5, strength = 8, defense = 8, speed = 12, dexterity = 12, intelligence = 14, resistance = 10 }` | A class on the character screen |
| `content.enemy("MUMMY", { health = 300, speed = 4, scale = 1.5, tint = "#f55", setup = f })` | Every enemy with that name |
| `content.dialog("DEMI", { [3] = "Hello there.", NAME = "Demi" })` | What people say |
| `content.text("Weapons/RAPIER", "Pointy Thing")` | Any text of the game |
| `content.names("weapon")`, `content.names("material")` | All that exist |

**Saves are safe.** The game crashes on things it doesn't know, so modded things never go into its save file. They're kept in `BepInEx/config/lua-saves` and put back on loading. Take a mod out and the save still works, put it back and its things return.

```lua
local data = saved{ visits = 0 }         -- belongs to the save file
data.visits = data.visits + 1
```

## Pictures, sounds, models: `assets`

File names count from your mod's folder. They're loaded once and kept.

| | |
|---|---|
| `assets.texture("a.png", true)` | PNG or JPG. `true` keeps pixels sharp |
| `assets.sprite("a.png")` | For icons |
| `assets.sound("a.ogg")` | WAV, OGG, MP3. `assets.play("a.ogg", position, volume)` |
| `assets.model("a.glb")` | GLB or OBJ from Blender. Copy it with `Object.Instantiate` |
| `assets.prepare({ "level.glb" }, function() ... end)` | Reads big GLB files in small steps, so the game doesn't stand still. `assets.model` has them at once afterwards |
| `assets.bundle("things")` | A Unity asset bundle, made with **Unity 2020.3**. Animations and new shaders come this way |
| `assets.paint(64, 64, function(x, y) return r, g, b, a end)` | A picture from code |
| `assets.replace_texture("name", "mine.png")` | Everywhere in the game. Also `replace_sound`, `replace_sprite`, `replace_mesh` |

Find the name of a texture by looking at it: `game.look(20).collider:GetComponent(Renderer).material.mainTexture.name`

`resources.set("EFFECTS/ICE", prefab or function(original) ... end)` replaces or adds anything the game loads by name. The lists are in **Game classes.html** under *Things to load*.

## Custom maps: `maps`

```lua
maps.add("Old Cellar", {
  base = "PITT_A1",                      -- the level it borrows you, the menus and the music from
  spawn = vec(0, 1, 0), yaw = 180,
  sky = "#0A0B16", light = "#3A3F52", fog = { "#0A0B16", 10, 60 },
  music = "cellar.ogg",
  borrow = { SEWER_A1 = { slime = "SLIME" } },   -- copies of things from other levels
  models = { "cellar.glb" },              -- big files that build uses: read in small steps before the level changes
  build = function(map)
    map:model("cellar.glb", vec(0, 0, 0))        -- your level from Blender, solid by itself
    map:room(vec(20, 0, 0), vec(10, 4, 10), { texture = "bricks.png", tile = { 4, 2 }, doors = { west = true }, surface = "STONE" })
    map:light(vec(0, 3, 0), { color = "#FFC080", range = 14, flicker = 0.3 })
    map:put("slime", vec(20, 0, 3))
    map:drop("weapon", "STAR RAPIER", vec(20, 0.5, 0))
    map:exit(vec(0, 1, -8), vec(2, 3, 1), "HUB_01", vec(0, 1, 0), 0)
  end,
})
maps.gate{ level = "HUB_01", at = vec(3, 0, 5), to = "Old Cellar" }     -- a way in
```

`maps.go("Old Cellar")` goes there right away. Its name also works wherever the game takes the name of a level.

| On `map` | |
|---|---|
| `map:box(center, size, look)`, `map:ball`, `map:pillar` | `look`: `color`, `texture`, `tile`, `rotation`, `surface`, `solid = false` |
| `map:ramp(from, to, width, look)`, `map:room(center, size, look)` | A room can have `floor`, `ceiling = false` and `doors = { north = 3 }` |
| `map:model(file or prefab, at, { scale, rotation, solid, surface })` | |
| `map:put(what, at, { yaw, scale })` | A borrowed thing, a prefab, or a path of the game |
| `map:light(at, look)`, `map:sun(rotation, look)` | |
| `map:air{ light = "#5050A0", fog = { "#101030", 20, 300 } }` | Other light and fog, any time. Fog: colour, where it begins, where nothing is left |
| `map:zone(at, size, enter, leave)` | Calls `enter(map)` when the player walks in |
| `map:use(object, "Open", f)` | Something to interact with |
| `map:exit(at, size, level, spawn, yaw)`, `map:drop(kind, name, at)` | |
| `map:navigation()` | Where enemies can walk. Happens by itself after `build`. On a very big map only once somebody is there who walks, and in the background |
| `map.root`, `map.player`, `map.control` | |

- One unit is one metre. The player is about two metres tall.
- From Blender: export as **glTF Binary (.glb)** with the textures inside. Unity asset bundles work too: `map:model(assets.bundle("level"):LoadAsset("Level"))`
- Surfaces decide what footsteps and hits sound like: ASH, DEAD, DIRT, FIRE, FLESH, GHOST, MAGIC, METAL, PAPER, SLIME, SNAIL, SNOW, STONE, WATER, WOOD.
- To find something worth borrowing, go to a level and put `for _, e in ipairs(game.all("AI_simple")) do print(e.name) end` into a mod and look into F1.
- Saving inside a map works. Without the mod the save opens in the borrowed level.
- When you play together, everybody needs the same map.

## Your own scripts on objects

```lua
core.component(gameObject, {
  Start = function(self) self.t = 0 end,
  Update = function(self, dt) self.transform:Rotate(0, 90 * dt, 0) end,
  OnTriggerEnter = function(self, other) end,
  OnDestroy = function(self) end,
})
```
Also `OnEnable`, `OnDisable`, `LateUpdate`, `FixedUpdate`, `OnTriggerStay`, `OnTriggerExit`, `OnCollisionEnter`, `OnCollisionExit`. Copies of the object get their own copy of the table.

## Menus and things on screen: `ui`

```lua
local on, size, name = true, 5, ""

ui.window{
  key = "F5", title = "My menu", width = 460, background = assets.texture("back.jpg"),
  draw = function(g)                              -- runs every frame, top to bottom
    g:text("Hello", { size = 20, bold = true })
    on = g:toggle("Switch", on, { note = "What it does" })
    size = g:slider("Size", size, 1, 10, 0.5, " m")
    name = g:input("Name", name, { placeholder = "nobody" })
    if g:button("Go") then ui.toast("Gone!") end
  end,
}

ui.hud(function(g, w, h)                          -- always on screen
  g:rect(20, 20, 160, 30, { radius = 15, color = "#000000aa", glow = 10, glow_color = "#FF9A5A" })
  g:write(20, 20, 160, 30, "Hi", { align = "center" })
end)
```

The game goes on behind a menu. Beside it you can click the game's own buttons, and what lies under it can't be hit. While you're walking around, click beside the menu to look and fight again, and press Left Alt to get back to the menu. Menus can be dragged by their title. When a new level loads, the open one closes. In a text box the keyboard belongs to the box, except for the F keys.

| Down the page | |
|---|---|
| `g:text(s, {size, bold, color, align, title})`, `g:note(s)`, `g:title(s)`, `g:space(n)`, `g:line()` | Colors: `"#rrggbb"`, `"accent"`, `"dim"`, `"good"`, `"bad"` |
| `g:button(s, {style, on, icon, enabled, tip, height})` | Returns `true` when clicked, and which mouse button. Style: `"danger"`, red letters |
| `tab = g:tabs({"A", "B"}, tab)` | |
| `i = g:choice(s, { "A", "B" }, i)` | a line with an arrow on each side, like in the game's settings |
| `i = g:dropdown(s, { "A", "B" }, i, {custom, hint})` | A line with a button that opens a list with a search box in it. Returns `i` while nothing was picked, the number of the row that was, or what the player typed. `i` can also be a text of your own that is no row. `custom` is optional: `custom(text)` gives back the text to take, or `nil` and why not, and adds the row "Custom value…". `hint` is the grey text in the search box. Client only, server scripts don't have it |
| `v = g:toggle(s, v, {note})`, `v = g:slider(s, v, min, max, step, unit or function, normal)` | Unit `"%"` shows 0.5 as 50%. A step below 1 always goes to 0.01, a whole step stays whole. Shift while dragging is ten times finer. The round arrow at the end puts back `normal`, or without it the value the slider had when it was first shown |
| `r, g, b = g:picker(r, g, b)` | A colour field, a bar for the hue and a box for `#RRGGBB`. Each number from 0 to 1 |
| `v, enter, cancelled = g:input(s, v, {password, placeholder, max, big, upper, readonly, history, stay})` | `history = "name"` remembers what was entered, up and down bring it back. `stay` keeps the cursor in the box after Enter |
| `g:item(s, {on, icon, right, note})` | A line of a list, `true` when clicked |
| `g:row({1, 2, 80}, f, f, f)` | Side by side: shares of the width, above 10 in pixels |
| `g:card(f, {color, glow, picture})`, `g:scroll(height, f, name, {newest})`, `g:disabled(yes, f)` | A list with a name knows where it was when it comes back. `newest = true`: it opens at its end and follows new lines until somebody scrolls up |
| `g:lines(height, {{text, color, id}})` | A log: the newest at the bottom, to scroll, mark and copy. `id`: a number that goes up, so a place in it stays where it is while new lines come |
| `i = g:grid(list, columns, height, function(item, i, x, y, w, h, over) end)` | 0 columns: as many as fit |
| `g:picture(texture, height)`, `g:colors({...})`, `g:tip(text, height)` | |
| `x, y, w, h = g:place(height)` | Room for your own drawing |

| Anywhere, with x, y, width, height | |
|---|---|
| `g:rect(x, y, w, h, {color, radius, border, glow, glow_color, hollow})` | |
| `g:frame(x, y, w, h, texture, {bright})`, `g:plate(x, y, w, h)`, `g:bar(x, y, w, h, 0.7, {color})` | the pink frame around a face, the crimson name plate, a bar like the game's |
| `g:write(x, y, w, h, text, {size, bold, color, align, shadow, title})`, `g:image(x, y, w, h, texture, {radius, color, crop})` | |
| `text, enter, cancelled = g:edit(x, y, w, h, text, {the same as g:input, and shadow})` | A text box without a frame |
| `g:spin(degrees, x, y, f)`, `g:alpha(0.5, f)` | |

`ui.toast(text, {color, time})`, `ui.copy(text)`, `ui.paste()`, `ui.typing()`, `ui.open()`, `ui.theme{ accent, font, title_font }`.

Every text box knows Ctrl+A, C, X, V and Z, the arrow keys, Ctrl+arrows for whole words, Shift to select, Home and End, and the mouse.

The menus are built from the game's own pieces: frames, boxes, arrows and letters are taken from what the game has loaded, nothing of it is in the mod's files. The letters are traced once and kept in `BepInEx/cache/menu-letters-1.ttf`; delete that file and they're made again. `title = true` writes in the game's capitals, from white to lavender. How it's done is in `src/Skin.cs` and `src/Lettering.cs`.

**Colours inside of text** work everywhere something is written: chat, names a script gives, toasts, buttons, labels. They're Minecraft's: `&0` to `&9` and `&a` to `&f` are colours, `&l` bold, `&o` italic, `&n` underlined, `&m` struck through, `&k` scrambled, `&r` back to normal. A colour also ends bold and the rest. Any other colour: `&#FF8800`, `&#FF880080` (the last two say how solid it is) or `&rgba(255, 136, 0, 0.5)`. `&&` is a plain &.

```lua
player:set_name("&4[Admin] &f" .. player.account)
server.say("&6The hill is up. &l&#FF8800First to 60 wins!")
player:say("careful", "rgba(255, 80, 80, 0.8)")                      -- the whole line
```

Wherever a colour is asked for, `"#FF8800"`, `"#FF880080"`, `"rgba(255, 136, 0, 0.5)"` and `"&6"` all do. `ui.plain(text)` takes the codes out, `ui.tags(text)` turns them into what the game's own texts understand. Names people give themselves lose their codes, only scripts can colour a name.

Taken keys: F1 (Lua), F6 (content), F8 (console), F10 (menu). `ui.theme{ accent = "#7FE08A" }` changes the colour of everything.

Keys: `keydown("K")`, `keyheld("K")`, `keyup("K")`. They stay quiet while somebody types.

## Settings

```lua
local cfg = config{ speed = 5, name = "" }
cfg.speed = 6                                    -- that's it, it's saved
```
In `BepInEx/config/<id>.json`.

## Multiplayer

For mods that everybody has installed. What only your server should do belongs in a server script (below).

    local together = mods.get("lunacid.together")
    if together and together.online() then together.send("my.channel", { what = "hello" }) end
    events.on("together.message", function(channel, sender, value) ... end)

| | |
|---|---|
| `together.online()` `together.my_id()` `together.players()` | `players` is `{ [number] = name }` |
| `together.send(channel, value, to)` | to everybody in my area, or to one. Arrives as `together.message` |
| `together.shared(key)` | what a server script put there with `server.share`. News arrive as `together.shared` |
| `together.body(id)` | where somebody's body is, or nil |
| `together.pvp_on()` `together.is_admin()` | |

Events: `together.session` (joined or left) `together.playing` (in the level) `together.shared` `together.message` `together.respawned` `together.hit`

## Your own server

`LunacidServer` is a program of its own. It doesn't need the game, a graphics card or Steam, only Windows 10 or 11, or a 64-bit Linux.

**From the game:** main menu > *Host a server*, pick one of three, *Start and join*. You're its first admin.

- *Share a save*: friends come into the world of one of your saves, where you saved it, each with a character of their own. The save is copied to `BepInEx/hosting/save copies` first and only changes with *Save into this slot*.
- *Temporary server*: nothing people do there is kept, only the settings on the page.
- *Saved servers*: every folder beside LUNACID.exe with a `server.json` in it. *Save a basic server* makes a new one, with the admin menu and the script `welcome` to start from, and the newest server program. *Get the Linux server* (1.0.30) downloads the program for Linux into the folder you picked.

The program for all of them is in `BepInEx/server-program` and comes with the client. A saved folder has its own copy for `start-server.cmd`: `start-server.cmd` takes a newer one from there by itself, as long as the folder is beside LUNACID.exe. A folder saved before 1.0.10 needs the new `start-server.cmd` from there once, and on another PC you copy the program over by hand.

**On a server PC:** copy the server's folder (a saved one, or `LunacidServer`) there and start `start-server.cmd` (or `LunacidServer.exe` in cmd). Forward
the UDP port (27777) in the router. Type `serial` in your F8 console, click it to copy, and in the server's window: `admin add YOUR-SERIAL`. From then on you can do everything
from inside the game with **F5** (the script `admin`).

    LunacidServer.exe --port 27778 --name "Second server" --dir D:\\servers\\two      several on one PC
    sh start-server.sh                                                              on Linux, with the Linux program LunacidServer beside it ("Get the Linux server" in the menu puts it there)
    dotnet publish standalone -c Release -f net8.0 -r linux-x64 --self-contained -p:PublishSingleFile=true -p:EnableCompressionInSingleFile=true      makes that program, from the source in LunacidLua

Files next to it: `server.json` (settings, with comments), `scripts/`, `data/` (admins, bans, keys, characters, what scripts
store, logs). Commands: type `help` in the line that starts with `>`. `restart` closes the whole server and opens it again.

**The admin menu is a script** like any other: `scripts/admin`. F5 or `/admin` opens it for admins: people, scripts, settings, bans and the
server's console. Admins are made by serial (`admin add SERIAL`, or F5 > People), never by name, because anybody can change theirs. `admins` lists them
with numbers, `admin remove 2` takes one off. Change it, replace it, or take `"admin"` out of `"scripts"` and nobody has one.

### Keys in the game

| | |
|---|---|
| F10 | the whole main menu, anywhere: servers, players, hosting, settings, character, disconnect. Crosshair and keys are in Settings and need no mod |
| F10 > Settings > General, Gameplay, Video, Audio | everything the game itself lets you set. "Stretched" under the resolution pulls a picture of another shape to the edges of the screen, without black bars: the screen itself is switched while the game is in front |
| Esc | the same menu. Two switches under Settings > Keys: whether it comes before what Esc does in the inventory and in conversations, and whether it opens at all while Esc would do nothing |
| F8 | the console, anywhere, also without a server: `serial` `connect ADDRESS` `disconnect` (or `dc`) `reconnect` `name NEW` `players` `say TEXT` `clear` `quit`, and keys: `bind mouse4 +jump` `unbind mouse4` `binds` `unbindall`, `actions` lists what a key can do. Anything else goes to the server as a command. Click a line to copy it |
| T | chat. The mouse is free while it's open: mark what was said (two clicks for a word, three for a line) and copy it with Ctrl+C or a right click. Up and down bring back what you wrote, the wheel, Page Up and Page Down scroll |
| F5, F7 | admin menu and PvP menu, on servers that run those scripts |

### What a server puts on your PC

Everything a server's scripts need lands in `BepInEx/server-resources/<server>/<script>/`: client.lua, models, pictures, maps, with their
real names. Nobody has to install anything to play with a server's grappling hook, maps or weapons. A file is downloaded again only when it changed,
and every file is checked before it runs, so editing one there just brings the server's version back. The folder can be deleted at any time.
Everything is encrypted by the server and stays encrypted on your PC: models, pictures, sounds, texts and scripts. The `.lua` files of a script's `client` list are compiled as
well. Only players who join get the keys, and files are opened in memory only. This makes stealing them hard, not impossible: your PC has to run and show it all, so somebody
skilled who changes the client can still get at it. What nobody may see belongs in server.lua.

For server owners: the key of the files is in the server's `data/files.key`. Keep it to yourself, and take it along when you move the server. Without it there is a new one, and
everybody downloads everything once more.

The combat is one of those scripts too: `scripts/pvp`, with everything it does in its `client` folder. There's no combat mod any more.

Servers can only send scripts that run behind the fence (below), never whole mods. A whole mod can do anything on a PC, so any server
you join could take it over.

**Server list.** Any server can keep a list: `"keep_list": true`. Others put its address into `"announce"`, players add it
in the Public tab. A server is only listed if it really answers at its address.

**The global list.** The Public tab also reads `global_list.json` from github.com/fekavadasz/LunacidServerList
(a change shows up within about half a minute while the tab is open):
`[ { "name": "My server", "code": "XXXX-XXXX-XXXX" } ]`. Only codes of public addresses count, and a code can be
turned back into the address, so only list a server whose address may be known.

**The public switch.** *Show it in the public server list* on the Host page (`"public": true` in server.json) puts a server that runs from the
game's menu under Public for everybody who has Steam running, with its name, description and number of players. It uses a Steam lobby, so there's no list to run and
nothing to forward. People join it through Steam. It's gone when the server stops. A server started with `start-server.cmd` can't be there.

### Joining

Nobody joins out of a running save. You pick a character and a save in the main menu, connect, the files arrive, and only then your
character is loaded, at the place the **server** decides. Dying brings you back there too. With `"characters": "own"` people bring
the things from their save, which itself stays untouched unless they switch on *Save progress*. With `"characters": "server"` everybody has a
character that lives on the server and starts as `"starter"`. `"roam": false` keeps people from leaving through doors.

Your name in the game is the one from Settings > Account. A script can give you another one with `player:set_name`.

### Serials

A serial is made from the mainboard and the system disk. Only hashes leave the PC. Each PC also has a private key that Windows locks to it, and
joining means signing something with it, so a server that knows your serial can't use it elsewhere. A ban holds for the serial and for every
single part, so a new disk doesn't get anybody back in. If somebody's key is lost (new Windows account, for example), `forget SERIAL`
lets them back in.

Your serial is shown in one place: type `serial` in your own F8 console. The server's window, the admin menu and other players never see it. Scripts on the
server can read `player.serial` to remember somebody.

What this can't do: the client runs on the player's PC. Somebody who changes the client itself can make up a serial, as with
every serial system without a kernel driver. Use a password or `server.on("connect", ...)` with a list of known serials if it has to be tight.
The same goes for health, bags and hits: the players' games report them.

## Server scripts

Like a resource in MTA or FiveM, or a Script and LocalScript in Roblox.

    LunacidServer/scripts/my-thing/
      resource.json
      server.lua        runs only on the server, nobody else ever gets it
      client.lua        sent to every player and runs on their PC, compiled and encrypted
      files/logo.png    sent along

    {
      "name": "My thing",
      "description": "shown in the list",
      "server": "server.lua",
      "client": ["client.lua"],
      "files": ["files/*.png"],
      "watch": ["files/*"]
    }

Switch it on in the Host page, in F5 > Scripts, or with `start my-thing`. `restart my-thing` reads it again while people play.
`"watch"` is optional: when something changes there, the script is read again by itself, while people play. `on("stop")` gets `true` when it's only that.
Files may be lua, json, txt, png, jpg, wav, ogg, mp3 and glb, as big as you like, 400 of them per script. A player downloads a
file once; it's kept until it changes.

### The server part

    server.on("join", function(player) server.say(player.name .. " is here") end)

    server.command("gold", function(player, words)
      player:give("gold", tonumber(words[1]) or 10)
    end, { help = "how much", admin = true })

    server.receive("pressed", function(player, what)      -- from client.lua
      server.broadcast("flash", player.name, what)         -- to every client.lua
    end)

The server has no game running, so there's no `GameObject` here. Plain Lua, `vec` `dist` `after` `every` `start` `wait` `time()` `json`
`require` `pick` `filter` `map` `keys` `copy` `split` `trim` `clamp`, and:

| | |
|---|---|
| `server.on(event, f)` | see below |
| `server.on_call("Class.Function", f)` | any function of the game, on any player's PC: f(player, { object, at, args }). The names are in Game classes.html |
| `server.command(name, f, { help, admin })` | `/name` in chat and in the console. f gets the player, the words, the whole rest |
| `server.say(text, color)` `server.say_as(name, text)` | into everybody's chat |
| `server.spawn(level, at, yaw)` | where newcomers start, and where people come back who are on a map without a spawn of its own. A custom map works too |
| `server.map_spawn(level, at, yaw)` | a spawn for one map: whoever is on it comes back there, so people can play on different maps at once. `true` instead of a place: the start the map was made with, `false`: none. Only the name: what's set |
| `server.camera{ view, side, height }` | how everybody sees themselves: `view` is `"first"`, `"left"`, `"right"` or `"third"` (either side), `side` 0 to 1.2, `height` 0 to 0.8. What you leave out stays the player's choice, `server.camera()` gives it all back. How far back the camera is comes from the field of view |
| `server.crosshair(on)` | `false` hides everybody's crosshair, `player:crosshair(false)` one player's |
| `server.send(player, event, ...)` `server.broadcast(event, ...)` | to client.lua. Numbers, text, true/false, vec and tables of them |
| `server.receive(event, f)` | from client.lua. f gets the player first |
| `server.players()` `server.player("nam")` | who's here; the start of a name, a whole serial or a number |
| `server.store(defaults)` | a table that's still there next time, saved by itself |
| `server.rules{ pvp, loot, roam, warp, damage }` | until the server closes. `server.setting("name")` reads server.json |
| `server.share(key, value)` | for mods the players have: whatever key they listen to |
| `server.start(id)` `server.stop(id)` `server.running(id)` `server.get(id)` | other scripts; `get` is what their server.lua returned |
| `server.read(file)` `server.write(file, text)` | in the script's own folder |
| `server.console("ban Bob 24 cheating", by)` `server.log(...)` | runs a line of the server's console and returns what it answered |
| `server.settings()` `server.set(key, value)` | what's in server.json; `set` changes it for good |
| `server.scripts()` `server.switch(id, on)` `server.bans()` `server.unban(id)` | what the admin menu is made of |
| `server.stamp(file)` | a text that changes whenever the file does |
| `server.files(folder)` | the files in the script's folder |

A player: `p.id` `p.name` `p.account` `p.serial` `p.address` `p.data` (an empty table for you)

| | |
|---|---|
| know | `p:pos()` `p:yaw()` `p:level()` `p:health()` `p:max_health()` `p:mana()` `p:gold()` `p:stat("strength")` `p:bag("weapon")` `p:has("item", "Bomb")` `p:equipped("weapon1")` `p:ping()` `p:is_admin()` |
| tell | `p:say(text, color)` `p:message(text)` `p:toast(text)` `p:send(event, ...)` |
| things | `p:give(kind, name, n)` `p:take(kind, name, n)` `p:clear(kind)` `p:equip(kind, name, slot)` `p:wear{ weapon1 = "RAPIER", item3 = "Bomb" }` (the whole equipment page, `weapon1` to `weapon3`, `ring1`, `ring2`, `item1` to `item5`; `worn` says when it's done). The kinds: weapon, ring, item, material, gold |
| body | `p:noclip(on)` `p:heal(share)` `p:hurt(n)` `p:kill()` `p:respawn()` `p:to_spawn()` (health stays as it is) `p:reload()` (builds the level anew) `p:set("strength", 40)` `p:speed(2)` `p:jump(2)` `p:gravity(0.5)` `p:freeze(on)` `p:god(on)` `p:model("Frog Knight")` `p:set_name("Sir Ati")` |
| place | `p:teleport(at, yaw, level)` `p:push(vec(0, 10, 0))` `p:set_spawn(level, at, yaw)` `p:camera{ view = "third", side = 0.6 }` (like server.camera, for one). `p:respawn(true)` and `p:to_spawn(true)` go to the server's spawn instead of the map's |
| out | `p:kick(reason)` `p:ban(reason, hours)` |

Events, all with the player first. Each has a section of its own with an example further down, in *Every event, one by one* and *Server events, one by one*:

| | |
|---|---|
| server | `spawn` (somebody moved the server's spawn: { level, at, yaw }) `join` `leave` `connect` (before they're in: { name, serial, address, mods }; return a text to refuse) `voice` (who hears whom, see *Voice chat*) `ready` (their client.lua runs) `chat` (text; return false to swallow it, a text to change it) `died` (killer or nil) `respawn` `hit` (attacker, damage, died) `level` (name) `inventory` `admin` `tick` (dt) `start` `stop` |
| player | `playerHurt` (what, damage, element) `playerJump` `landed` `interact` `xpGained` `statsChanged` `refilled` `lunacyChanged` `poisoned` |
| fighting | `weaponFire` `weaponAttack` `weaponBlock` `weaponSwapped` `spellCast` `ringsChanged` `enemyStarted` `enemyHurt` `enemyDied` `enemyAlerted` `bossStarted` `bossPhase` `bossEnded` `companionHurt` `companionDied` |
| things | `itemUsed` `nextItem` `pickup` `lootRolled` `shopOpened` `shopBuy` `shopClosed` `alchemyOpened` `forged` `fishCaught` `fishLost` |
| world | `doorUsed` `buttonPressed` `platePressed` `elevatorMoved` `secretFound` `portalUsed` `boatStarted` `fountainUsed` `keyUsed` `loreRead` `objectHurt` `objectBroken` `levelLeaving` |
| talking | `npcTalked` `dialogStarted` `dialogLine` `dialogYes` `dialogNo` `dialogEnded` `menuOpened` `gameMessage` |

Things of the game arrive as `{ name, at }`. By the time you hear of something it has happened. To **stop** or change it, listen in client.lua,
where the same events exist and an answer counts: `on("playerHurt", function() return false end)`.

Never believe a number a client sends you. Let the client say what the player *wants*, and decide on the server.

### The client part

It comes from somebody else's PC, so it runs behind a fence: no files, no real objects of the game, no `import`, no
other mods, and a call that never ends is stopped. This is what it has, besides plain Lua:

| | |
|---|---|
| `on(event, f)` | whatever the server sends, every event from above, and `update` (dt) `level` (name) `jump` `hit` `landed` `respawn` `knocked`. `move` (dt) comes every physics step: return false and you moved them yourself |
| `on_call("Class.Function", f)` | f(object, args) before it runs. Return false to stop it |
| `server.send(event, ...)` | to `server.receive`. What a script sends while it loads arrives right after `on("ready")` on the server's side (before client 2.46.0 it was lost) |
| `content` | see the next chapter |
| `me` | `id()` `name()` `playing()` `level()` `pos()` `look()` `eyes()` `velocity()` `grounded()` `crouching()` `health()` `max_health()` `weapon()` `model()` `admin()`, and `set_velocity(v)` `push(v)` `teleport(v, yaw)` `heal(n)` `hurt(n)` `speed(x)` `jump(x)` `gravity(x)` `freeze(on)` `message(text)`. For moving somebody yourself: `touching()` `swimming()` `frozen()` `wish()` (where the keys point) `walk_speed()` `jump_speed()` `fall_gravity()` `no_fall()` `jump_sound()` `hand()` (where the hand is). `safe(on)`: nothing can hurt them. `feet(f)`: f("step"), f("land"), f("jump") in place of the game's own sounds. `picture()`: their profile picture as text, `ui.picture(text)` makes a picture of it again |
| `players()` | `{ id, name, level, pos, health, me, here, grounded, crouching }` each |
| `world` | `box{ at, size, color, rotation, solid, image }` `ball{}` `pillar{}` `model{ file, at, scale, solid }` `light{ at, color, range, intensity }` `zone{ at, size, enter, leave }` `sound(file, at, volume)` `effect("EFFECTS/...", at)` `ray(from, dir, distance, { radius, solid })` `line{ width, image, color }` `screen(at)` `hide("LEVEL/...")` (a thing of the level, gone until the script ends) |
| what those return | `remove()` `move(v)` `turn(x, y, z)` `size(v)` `color("#ff0000")` `pos()` `alive()` |
| `files("maps/")` `read("maps/arena.json")` | what came along with the script, but not the Lua of the `client` list |
| `ui` | `window{ title, width, key, draw }` `hud(f)` `toast(text)` `image(file)`, drawn with the same `g` as in the chapter about `ui` |
| `game` | `player()` `control()` `alive(x)` `clock()` `step()` `stat(which, points)`: stand-ins for the game's `Player_Control_scr` and `CONTROL`, see below |
| `hook` | `hook.before("Weapon_scr", "OnFire", function(weapon, call) end, order)`, also `after` and `finally` |
| `fight{ attack, accept, push, landed, block, delay }` | this script decides what a hit between players does |
| the rest | `vec` with `:len()` `:unit()` `:dot(v)`, `dist` `after` `every` `start` `wait` `keydown` `keyheld` `json` `print` `clamp` `lerp` `round` `split` `trim` `keys` `filter` `copy` |

**Changing the fighting itself.** `game.player()`, `game.control().EQ_WEP` and what hooks hand you are stand-ins: they show the numbers, texts, switches and
vectors of the real thing, under the names from Game classes.html, and take numbers, switches and vectors. Of the functions only these work: `weapon:OnFire(state)` `weapon:Block(stage)` `weapon:Reset(on)`
`weapon:cancel_wait()` `ring:Cast()` `ring:dim(on)`. Hooks work on `Player_Control_scr`, `CONTROL`, `Weapon_scr`, `Magic_scr` and `AI_simple`; `call.data` is a table of your own for that one call.

    hook.before("Weapon_scr", "OnFire", function(weapon, call)
      if weapon.name:find("AXE") then weapon.cooling = 0 end        -- axes never have to wait
    end)

And `me` can do more for it: `me.crouch(on, share)` shrinks the hitbox, body and view, `me.crouch_key()` and `me.reload_key()` (is it down? everybody's own key), `me.kit{ health, mana, no_weapons, ... }` lends everybody the same gear
and gives their own back afterwards, `me.facing_player(distance, angle)`, `me.set_velocity(v, on_foot)`. The scripts `pvp` and `grappling-hook` are the best examples.

Things made with `world` are only on that one screen. Every player's client part makes its own, so they all see the same.
They're gone after a change of level: make them again in `on("level", ...)`.

## Every event, one by one

All of these exist in three places, and the examples are written for the second:

| Where | How | What you get | Can you answer? |
|---|---|---|---|
| a mod of your own (singleplayer too) | `events.on("name", f)` | the real objects of the game: `enemy.health`, `enemy.transform.position` | yes |
| `client.lua` of a server script | `on("name", f)` | things of the game as `{ name, at }`, numbers and text as they are | yes |
| `server.lua` | `server.on("name", f)` | the player first, then the same as in client.lua | no, it has happened already |

An answer is what your function returns. Return nothing and everything goes on as usual. If several listen, the first answer counts.
The same example in a mod: write `events.on` for `on`, `game.message` for `me.message`, `game.scene()` for `me.level()`, and leave out `server.send`, which only server scripts have.

```lua
-- the same event in all three places
events.on("enemyDied", function(enemy) game.give("gold", math.floor(enemy.health_max / 10)) end)     -- a mod
on("enemyDied", function(enemy) ui.toast(enemy.name .. " is dead") end)                              -- client.lua
server.on("enemyDied", function(player, enemy) player:give("gold", 10) end)                          -- server.lua
```

### The player

#### `playerReady`

- **When:** a level is there and the player stands in it, after loading a save, a change of level or joining.
- **You get:** player, control.
- **Answer:** none, it only tells you.
- **Good for:** Show a greeting, or set something that has to be set again after every load.

```lua
on("playerReady", function() ui.toast("Welcome to " .. me.level()) end)
```

#### `playerHurt`

- **When:** something is about to hurt the player: an enemy, a fall, poison, or `me.hurt`.
- **You get:** player, amount, element (0 normal, 1 fire, 2 ice, 3 poison, 4 light, 5 dark).
- **Answer:** a number changes the damage, `false` stops it.
- **Good for:** Fire resistance, no damage in a safe area, a difficulty of your own.

```lua
on("playerHurt", function(_, amount, element)
  if me.level() == "HUB_01" then return false end          -- nobody gets hurt in the hub
  if element == 1 then return amount * 0.5 end              -- fire does half
end)
```

#### `playerDied`

- **When:** the player is about to die.
- **You get:** player.
- **Answer:** `false` stops it. Give health back then, or it's tried again.
- **Good for:** A second chance, once per life.

```lua
local used = false
on("playerDied", function()
  if used then return end
  used = true me.heal(50) me.message("Not yet.")
  return false
end)
on("respawn", function() used = false end)
```

#### `playerJump`

- **When:** the jump key was pressed, also in the air.
- **You get:** player.
- **Answer:** `false`: no jump.
- **Good for:** No jumping in one place, or a sound with every jump.

```lua
on("playerJump", function() if me.level() == "Prison" then return false end end)
```

#### `landed`

- **When:** the feet touch the ground after a fall.
- **You get:** the feet.
- **Answer:** none, it only tells you.
- **Good for:** Dust or a sound when somebody lands. In client.lua there's another `landed`, for your bullets, see further down: the first value is a table here and a number there.

```lua
on("landed", function(what)
  if type(what) == "table" then world.effect("IMPACTS/IMPACT_DIRT", me.pos()) end
end)
```

#### `interact`

- **When:** the key for using things was pressed.
- **You get:** player.
- **Answer:** `false`: nothing is used.
- **Good for:** A place of your own that reacts to the key.

```lua
local altar = vec(4, 0, 9)
on("interact", function()
  if dist(me.pos(), altar) < 2 then server.send("altar") return false end
end)
```

#### `xpGained`

- **When:** the player is about to get experience.
- **You get:** amount.
- **Answer:** a number changes it, `false`: none.
- **Good for:** A weekend with double experience.

```lua
on("xpGained", function(amount) return amount * 2 end)
```

#### `statsChanged`

- **When:** the game worked out the player's values anew: a level up, new gear, a load.
- **You get:** nothing.
- **Answer:** none, it only tells you.
- **Good for:** Keep your own display up to date.

```lua
on("statsChanged", function() most = me.max_health() end)
```

#### `refilled`

- **When:** health or mana was filled up, by a crystal for instance.
- **You get:** which: -1 everything, 0 health, 1 mana, 2 lunacy gone, 3 the grey part of the health bar.
- **Answer:** none, it only tells you.
- **Good for:** Something extra at a crystal.

```lua
on("refilled", function(which) if which == -1 then ui.toast("Rested") end end)
```

#### `lunacyChanged`

- **When:** the moonlight is about to add lunacy.
- **You get:** how much.
- **Answer:** `false`: none.
- **Good for:** A ring that protects from the moon.

```lua
on("lunacyChanged", function() if me.weapon() == "MOON SHIELD" then return false end end)
```

#### `poisoned`

- **When:** an effect is about to start: poison, bleeding and the like.
- **You get:** type (0 bleeding, 1 poison, 2 curse, 3 water, 4 slow, 5 blind, 6 drain, 7 experience drain, 8 grabbed, 9 infection), seconds.
- **Answer:** `false` stops it.
- **Good for:** Nobody can be poisoned on your server.

```lua
on("poisoned", function(type) if type == 1 then return false end end)
```

### Fighting

#### `weaponFire`

- **When:** the attack button went down or up.
- **You get:** weapon, 0 = pressed, 1 = let go.
- **Answer:** `false`: the game does nothing with it.
- **Good for:** No weapons in the hub.

```lua
on("weaponFire", function() if me.level() == "HUB_01" then return false end end)
```

#### `weaponAttack`

- **When:** a weapon really swings or shoots, so once for every hit or shot.
- **You get:** weapon.
- **Answer:** `false` stops it.
- **Good for:** Count strikes, or make a sound with one weapon.

```lua
local n = 0
on("weaponAttack", function(weapon) n = n + 1 if weapon.name:find("RAPIER") then ui.toast("Strike " .. n) end end)
```

#### `weaponBlock`

- **When:** a block starts, is hit or ends.
- **You get:** weapon, stage: 0 raised, 4 something hit it, 5 lowered.
- **Answer:** `false` stops it.
- **Good for:** A reward for a good block.

```lua
on("weaponBlock", function(_, stage) if stage == 4 then me.heal(1) end end)
```

#### `weaponSwapped`

- **When:** another weapon is in the hand.
- **You get:** weapon, or nothing for bare hands.
- **Answer:** none, it only tells you.
- **Good for:** Write its name on the screen.

```lua
on("weaponSwapped", function(weapon) ui.toast(weapon and me.weapon() or "Fists") end)
```

#### `spellCast`

- **When:** a ring is about to cast.
- **You get:** ring.
- **Answer:** `false` stops it.
- **Good for:** Rings are off while a round begins.

```lua
local starting = false
on("round", function(on) starting = on end)               -- sent by server.lua
on("spellCast", function() if starting then return false end end)
```

#### `ringsChanged`

- **When:** the two rings changed.
- **You get:** name of the first, name of the second.
- **Answer:** none, it only tells you.
- **Good for:** Tell the server what somebody wears.

```lua
on("ringsChanged", function(first, second) server.send("rings", first, second) end)
```

#### `enemyStarted`

- **When:** an enemy appeared.
- **You get:** enemy.
- **Answer:** none, it only tells you.
- **Good for:** Count what's in a level.

```lua
local alive_now = 0
on("enemyStarted", function() alive_now = alive_now + 1 end)
on("level", function() alive_now = 0 end)
```

#### `enemyHurt`

- **When:** an enemy is about to lose health.
- **You get:** enemy, amount.
- **Answer:** a number changes it, `false` stops it.
- **Good for:** Critical hits.

```lua
on("enemyHurt", function(_, amount) if math.random() < 0.1 then ui.marker(true) return amount * 3 end end)
```

#### `enemyDied`

- **When:** an enemy is about to die.
- **You get:** enemy.
- **Answer:** `false` stops it.
- **Good for:** Money for a kill.

```lua
on("enemyDied", function(enemy) server.send("killed", enemy.name) end)
```

#### `enemyAlerted`

- **When:** an enemy notices the player.
- **You get:** enemy.
- **Answer:** `false`: it doesn't.
- **Good for:** Sneaking that works.

```lua
on("enemyAlerted", function() if me.crouching() then return false end end)
```

#### `bossStarted`

- **When:** a boss fight begins.
- **You get:** boss.
- **Answer:** `false` stops it.
- **Good for:** Your own music for the fight.

```lua
on("bossStarted", function() server.send("boss", true) end)
```

#### `bossPhase`

- **When:** a boss goes into its next phase.
- **You get:** the boss's health bar.
- **Answer:** none, it only tells you.
- **Good for:** A warning on the screen.

```lua
on("bossPhase", function() ui.toast("It gets angry", "#FF6A5A") end)
```

#### `bossEnded`

- **When:** a boss fight is over.
- **You get:** boss.
- **Answer:** none, it only tells you.
- **Good for:** Stop the music, give a reward.

```lua
on("bossEnded", function() server.send("boss", false) end)
```

#### `companionHurt`

- **When:** a summoned companion is about to be hurt.
- **You get:** companion, amount.
- **Answer:** `false` stops it.
- **Good for:** Companions that can't be hurt.

```lua
on("companionHurt", function() return false end)
```

#### `companionDied`

- **When:** a companion is about to die.
- **You get:** companion.
- **Answer:** `false` stops it.
- **Good for:** Tell the player.

```lua
on("companionDied", function(who) me.message(who.name .. " is gone") end)
```

### Things

#### `itemUsed`

- **When:** a quick item is about to be used.
- **You get:** item.
- **Answer:** `false`: nothing happens and it isn't used up.
- **Good for:** No healing in the arena.

```lua
on("itemUsed", function(item)
  if me.level() == "FFA" and item.name:find("Vial") then me.message("Not in here") return false end
end)
```

#### `nextItem`

- **When:** the player went on to the next quick item.
- **You get:** nothing.
- **Answer:** none, it only tells you.
- **Good for:** A click of your own.

```lua
on("nextItem", function() world.sound("files/click.wav", nil, 0.4) end)
```

#### `pickup`

- **When:** something is about to be picked up.
- **You get:** the thing, type (0 weapon, 1 ring, 2 gold, 3 item, 4 material), name.
- **Answer:** `false`: it stays there.
- **Good for:** Only one weapon each.

```lua
on("pickup", function(_, type, name) if type == 0 then ui.toast("Leave the " .. name) return false end end)
```

#### `lootRolled`

- **When:** a chest or an enemy is about to drop something.
- **You get:** its loot table.
- **Answer:** `false`: nothing drops.
- **Good for:** No loot in a race.

```lua
on("lootRolled", function() return false end)
```

#### `shopOpened`

- **When:** a shop's window opened.
- **You get:** shop.
- **Answer:** none, it only tells you.
- **Good for:** A discount notice.

```lua
on("shopOpened", function() ui.toast("Everything half price today") end)
```

#### `shopBuy`

- **When:** the player is about to buy.
- **You get:** shop, which shelf, counted from 0.
- **Answer:** `false` stops it.
- **Good for:** The first shelf is only for admins.

```lua
on("shopBuy", function(_, which) if which == 0 and not me.admin() then return false end end)
```

#### `shopClosed`

- **When:** the shop's window closed.
- **You get:** shop.
- **Answer:** none, it only tells you.
- **Good for:** Show your own menus again.

```lua
on("shopClosed", function() shopping = false end)
```

#### `alchemyOpened`

- **When:** the alchemy table opened.
- **You get:** table.
- **Answer:** none, it only tells you.
- **Good for:** A hint for new players.

```lua
on("alchemyOpened", function() me.message("Three materials make one thing") end)
```

#### `forged`

- **When:** something was made at the alchemy table.
- **You get:** table, what came out.
- **Answer:** none, it only tells you.
- **Good for:** Count recipes somebody has found.

```lua
on("forged", function() server.send("forged") end)
```

#### `fishCaught`

- **When:** a fish was caught.
- **You get:** the fishing.
- **Answer:** none, it only tells you.
- **Good for:** A fishing contest.

```lua
on("fishCaught", function() server.send("fish") end)
```

#### `fishLost`

- **When:** a fish got away.
- **You get:** the fishing.
- **Answer:** none, it only tells you.
- **Good for:** Comfort.

```lua
on("fishLost", function() ui.toast("It was this big") end)
```

### The world

#### `doorUsed`

- **When:** a door is used.
- **You get:** door.
- **Answer:** `false`: it stays as it is.
- **Good for:** A door that's locked until the server says so.

```lua
local open = false
on("unlock", function() open = true end)                   -- sent by server.lua
on("doorUsed", function(door) if door.name == "GATE" and not open then me.message("Locked") return false end end)
```

#### `buttonPressed`

- **When:** a button or lever is used.
- **You get:** button.
- **Answer:** `false` stops it.
- **Good for:** Everybody has to press theirs.

```lua
on("buttonPressed", function(b) server.send("button", b.name) end)
```

#### `platePressed`

- **When:** a pressure plate goes down.
- **You get:** plate.
- **Answer:** `false` stops it.
- **Good for:** A trap that knows its victim.

```lua
on("platePressed", function() me.message("Click.") end)
```

#### `elevatorMoved`

- **When:** an elevator starts.
- **You get:** elevator.
- **Answer:** `false` stops it.
- **Good for:** Out of order.

```lua
on("elevatorMoved", function() return false end)
```

#### `secretFound`

- **When:** a secret wall opens.
- **You get:** wall.
- **Answer:** `false` stops it.
- **Good for:** Count secrets.

```lua
on("secretFound", function() server.send("secret", me.level()) end)
```

#### `portalUsed`

- **When:** a teleporter of the level is used.
- **You get:** teleporter.
- **Answer:** `false` stops it.
- **Good for:** No way out during a fight.

```lua
on("portalUsed", function() if fighting then return false end end)
```

#### `boatStarted`

- **When:** the boat leaves.
- **You get:** boat.
- **Answer:** `false` stops it.
- **Good for:** Wait for the others.

```lua
on("boatStarted", function() if #players() < 2 then me.message("Wait for a friend") return false end end)
```

#### `fountainUsed`

- **When:** a fountain is used.
- **You get:** fountain.
- **Answer:** `false` stops it.
- **Good for:** A fountain that costs something.

```lua
on("fountainUsed", function() me.hurt(5) end)
```

#### `keyUsed`

- **When:** a key fits.
- **You get:** the lock.
- **Answer:** `false` stops it.
- **Good for:** Tell everybody.

```lua
on("keyUsed", function() server.send("key") end)
```

#### `loreRead`

- **When:** a sign or a stone is read.
- **You get:** sign.
- **Answer:** `false`: no text.
- **Good for:** Your own text instead.

```lua
on("loreRead", function(sign) if sign.name == "SIGN_START" then me.message("Go left.") return false end end)
```

#### `objectHurt`

- **When:** a barrel, a door or a limb is hit.
- **You get:** thing, amount, element.
- **Answer:** `false`: no damage.
- **Good for:** Doors that only fire can break.

```lua
on("objectHurt", function(_, _, element) if element ~= 1 then return false end end)
```

#### `objectBroken`

- **When:** it is about to break.
- **You get:** thing.
- **Answer:** `false` stops it.
- **Good for:** Points for every barrel.

```lua
on("objectBroken", function(thing) if thing.name:find("BARREL") then server.send("barrel") end end)
```

#### `levelLeaving`

- **When:** the game is about to load another level.
- **You get:** the way out, name of the level.
- **Answer:** `false`: they stay.
- **Good for:** Nobody leaves before the round is over.

```lua
on("levelLeaving", function(_, name) if running then me.message("Not yet to " .. name) return false end end)
```

### Talking and menus

#### `npcTalked`

- **When:** somebody of the game is talked to.
- **You get:** the person.
- **Answer:** `false`: no conversation.
- **Good for:** See also `talk`, which is easier.

```lua
on("npcTalked", function(who) server.send("met", who.name) end)
```

#### `dialogStarted`

- **When:** the window of a conversation opens.
- **You get:** window.
- **Answer:** none, it only tells you.
- **Good for:** Hide your own display meanwhile.

```lua
on("dialogStarted", function() talking = true end)
```

#### `dialogLine`

- **When:** the next line is about to be said.
- **You get:** window.
- **Answer:** `false` stops it.
- **Good for:** A sound for every line.

```lua
on("dialogLine", function() world.sound("files/blip.wav", nil, 0.3) end)
```

#### `dialogYes`

- **When:** the player says yes.
- **You get:** window.
- **Answer:** `false`: the click does nothing.
- **Good for:** Remember a decision.

```lua
on("dialogYes", function() server.send("agreed") end)
```

#### `dialogNo`

- **When:** the player says no.
- **You get:** window.
- **Answer:** `false`: the click does nothing.
- **Good for:** Remember a decision.

```lua
on("dialogNo", function() server.send("refused") end)
```

#### `dialogEnded`

- **When:** the conversation is over.
- **You get:** window.
- **Answer:** none, it only tells you.
- **Good for:** Show your display again.

```lua
on("dialogEnded", function() talking = false end)
```

#### `menuOpened`

- **When:** the inventory opened.
- **You get:** control.
- **Answer:** none, it only tells you.
- **Good for:** Close your own menu then.

```lua
on("menuOpened", function() if board then board.close() end end)
```

#### `gameMessage`

- **When:** the game is about to show a message at the bottom.
- **You get:** text.
- **Answer:** `false`: not shown.
- **Good for:** Hide one message.

```lua
on("gameMessage", function(text) if text:find("saved") then return false end end)
```

### Only in a mod of your own

| Event | You get | Example |
|---|---|---|
| `update`, `lateUpdate`, `fixedUpdate` | seconds since the last one | `events.on("update", function(dt) t = t + dt end)`: every picture, after everything has moved, every physics step |
| `sceneLoaded` | scene, name, additive | `events.on("sceneLoaded", function(_, name, additive) if not additive then print("in " .. name) end end)` |
| `sceneUnloaded` | scene | `events.on("sceneUnloaded", function() things = {} end)`: forget what belonged to the old level |
| `mapLoaded` | map | `events.on("mapLoaded", function(map) map:light(vec(0, 5, 0), { range = 30 }) end)` |
| `saving` | control, slot | `events.on("saving", function(_, slot) print("slot " .. slot) end)`: the last moment to put something into the save |
| `loaded` | data, slot | `events.on("loaded", function(data) print(data.PLAYER_NAME) end)` |
| `modsLoaded` | nothing | `events.on("modsLoaded", function() other = mods.get("their.id") end)`: all mods are there now |
| `focus` | in front? | `events.on("focus", function(on) if not on then print("tabbed out") end end)`. Also in client.lua |
| `gui` | nothing | for Unity's own `GUI`. `ui.hud` is easier |
| `quit` | nothing | `events.on("quit", function() print("bye") end)` |
| `together.playing` | nothing | you're in the level of a server |
| `together.session` | nothing | you joined or left one |
| `together.message` | channel, sender, value | what another player's mod sent with `together.send` |
| `together.shared` | key, value | what a server script shared with `server.share` |
| `together.hit` | attacker, hit, died | another player hurt you |
| `together.respawned` | nothing | you're back after dying on a server |

## Server events, one by one

These are only in `server.lua`, with `server.on`. The player is `p` here.

#### `start`

Your script was read and everything in it exists. No player here, and nobody has to be on the server.

```lua
server.on("start", function() server.log("ready, " .. #server.players() .. " here") end)
```

#### `stop`

Your script ends: somebody switched it off, the server closes, or it's read again. In the last case you get `true`. The place to give back what you lent.

```lua
server.on("stop", function(comes_back)
  if not comes_back then for _, p in ipairs(server.players()) do p:speed(1) end end
end)
```

#### `tick`

128 times a second, with the seconds since the last one. Keep it short. For something that isn't needed that often `every` is better.

```lua
local left = 300
server.on("tick", function(dt) left = left - dt end)
every(1, function() server.broadcast("clock", math.ceil(left)) end)     -- once a second is enough for the screen
```

#### `connect`

Somebody is at the door, before they're in. You get `{ name, serial, address, mods }`, not a player yet. Return a text and they stay out and read it.

```lua
local friends = server.store{ serials = {} }
server.on("connect", function(who)
  if not contains(friends.serials, who.serial) then return "This server is for friends only" end
end)
```

#### `join`

They're in and on their way to the level. Their client.lua may not run yet, so what you send it is better sent on `ready`.

```lua
server.on("join", function(p) server.say(p.name .. " is here", "good") p:give("item", "Health Vial", 3) end)
```

#### `ready`

The client.lua of **your** script runs on their PC. The first moment `p:send` arrives for sure.

```lua
server.on("ready", function(p) p:send("round", number, scores) end)
```

#### `leave`

They're gone. `p` still has its name and serial, for the last time.

```lua
server.on("leave", function(p) teams[p.id] = nil server.say(p.name .. " left") end)
```

#### `chat`

Somebody wrote something that isn't a command. `false` swallows it, a text replaces it.

```lua
server.on("chat", function(p, text)
  if text:upper() == text and #text > 12 then return text:lower() end       -- no shouting
end)
```

#### `voice`

Does the second player hear the first one? Asked while somebody talks, five times a second at most for each two. `false`: not at all. `true`: wherever they are, like on a radio. A number: out of their mouth, up to so many metres, on the same map. Nothing: what `"voice"` in server.json says. More in the chapter *Voice chat*.

```lua
server.on("voice", function(from, to) if from.data.team == to.data.team then return true end return 15 end)
```

#### `died`

Somebody died. You get who did it, or nothing for a fall or a monster.

```lua
server.on("died", function(p, killer)
  if killer then killer.data.kills = (killer.data.kills or 0) + 1 server.say(killer.name .. " got " .. p.name) end
end)
```

#### `respawn`

They're back at their spawn.

```lua
server.on("respawn", function(p) p:god(true) after(3, function() if p:here() then p:god(false) end end) end)
```

#### `hit`

A player was hurt by another one. You get the one who was hurt, the attacker, how much, and whether they died of it.

```lua
server.on("hit", function(p, attacker, damage) attacker:toast("-" .. round(damage)) end)
```

#### `level`

They arrived in a level or on a map.

```lua
server.on("level", function(p, name) p:gravity(name == "Moon" and 0.3 or 1) end)
```

#### `inventory`

A new list of what they carry and how they are came in: `p:bag`, `p:has`, `p:gold`, `p:stat` and `p:equipped` are fresh now.

```lua
server.on("inventory", function(p) if p:has("item", "Bomb") then p:take("item", "Bomb") p:message("No bombs here") end end)
```

#### `worn`

What you ordered with `p:wear` is on.

```lua
server.on("worn", function(p) p:toast("Your gear is ready") end)
```

#### `admin`

They were made an admin, or aren't one any more.

```lua
server.on("admin", function(p) p:send("admin", p:is_admin()) end)
```

#### `spawn`

Somebody moved the server's spawn. You get `{ level, at, yaw }` and no player.

```lua
server.on("spawn", function(s) server.log("everybody starts in " .. s.level .. " now") end)
```

## Client script events, one by one

These are only in `client.lua`, with `on`, beside all of *Every event, one by one*. Whatever `p:send`, `server.send` and `server.broadcast` send arrives there too, under the name you gave it.

```lua
on("update", function(dt) angle = angle + 90 * dt lamp.turn(0, angle, 0) end)       -- every picture. Leave it out if you don't need it

on("level", function(name) if name == "Arena" then make_things() end end)           -- you arrived: things made with world are gone, make them again

on("move", function(dt)                                                            -- every physics step, before the game moves you
  if not flying then return end
  me.set_velocity(me.wish() * 12)
  return false                                                                     -- I did it, the game doesn't
end)

on("jump", function() if not me.grounded() then return false end end)               -- like playerJump, without the player

on("hit", function(from, damage, died, weapon, zone) ui.toast("-" .. round(damage) .. (zone == "head" and " head" or "")) end)      -- somebody hurt you

on("landed", function(who, weapon, zone, killed)                                    -- your me.shoot really hurt somebody
  if type(who) == "number" then ui.marker(zone == "head", killed) end               -- a table: that's the game's landed, from a fall
end)

on("respawn", function() ammo = 30 end)                                             -- you're back after dying

on("knocked", function() hook_rope(nil) end)                                        -- a hit of the script pvp sent you flying
```

## Hooks, one by one

A hook sits on any function of the game, an event is a hook somebody has made easy already. Look at *Game classes.html* for the names. Everything in this chapter ends with the mod or the script, and earlier with `.remove()`.

| | In a mod | In client.lua | In server.lua |
|---|---|---|---|
| before it runs | `hook.before(class, name, f, order)` | `hook.before` for `Player_Control_scr`, `CONTROL`, `Weapon_scr`, `Magic_scr`, `AI_simple`, and `on_call` for all others | `server.on_call`, it only tells you |
| after it ran | `hook.after` | `hook.after`, the same five | |
| always, also after an error | `hook.finally` | `hook.finally`, the same five | |
| instead of it | `hook.replace` | `hook.before` with `return false` | |

```lua
-- before: change what goes in, or stop it
hook.before("AI_simple", "Hurt", function(enemy, call)
  if enemy.health > 500 then call.damage = call.damage * 0.5 end      -- bosses take half
end)

-- after: look at what came out, or change it (mods)
hook.after("StaticFuncs", "calcStat", function(_, call) call.result = call.result * 1.1 end)

-- before and finally together: change something for one call and put it back, whatever happens
hook.before("Weapon_scr", "Attack", function(w, call) call.data.was = w.WEP_DAMAGE w.WEP_DAMAGE = w.WEP_DAMAGE * 2 end)
hook.finally("Weapon_scr", "Attack", function(w, call) w.WEP_DAMAGE = call.data.was end)

-- replace: yours instead of the game's (mods)
hook.replace("GOTO_LEVEL", "OnEnable", function(self) print("no way to " .. self.LVL) end)

-- the order: lower comes first. The handle: take it off again
local h = hook.before("Player_Control_scr", "OnJump", function() return false end, -100)
after(10, function() h.remove() end)

-- client.lua, any class of the game: f(object, args). false stops it
on_call("Door_scr.ACT", function(door) if door.name == "GATE" then return false end end)

-- server.lua: hears of it from every player's PC, too late to stop it
server.on_call("Door_scr.ACT", function(p, info) server.log(p.name .. " used " .. info.object) end)
```

### Hits between players: `fight`

Only in client.lua, and only one script at a time does this. Leave out what you don't need. `hit` is `{ damage, element, flags, away, look, weapon, zone }`; `flags` are bits: 1 is a critical hit, 4 a weapon in the hand, 8 to 64 are yours.

```lua
fight{
  attack = function(victim, hit)                     -- on the attacker's PC, before it's sent. false: no hit
    if me.velocity().y < -2 then hit.damage = hit.damage * 1.5 end          -- out of a jump
  end,
  accept = function(attacker, hit)                   -- on the victim's PC, before it hurts. false: no damage
    if safe then return false end
  end,
  push = function(hit) me.push(hit.away * 6 + vec(0, 3, 0)) end,             -- the victim is pushed away
  landed = function(victim, flags) ui.marker() end,  -- back on the attacker's PC: it counted
  block = function() return 0.3 end,                 -- how much still goes through a block, 0 to 1
  delay = function() return 0.4 end,                 -- seconds until somebody can be hurt again
}
```

## Every function of a server script

`server.lua`, each with an example. `p` is a player.

| `server.` | Example | |
|---|---|---|
| `name` | `print(server.name)` | the name of the script's folder |
| `on` | `server.on("join", function(p) end)` | listens to an event. `.remove()` ends it, here and wherever something is handed back |
| `on_call` | `server.on_call("Fountain.ACT", function(p, info) end)` | any function of the game, on any player's PC |
| `command` | `server.command("dice", function(p) server.say(p.name .. " rolls " .. math.random(6)) end, "roll a die")` | `/dice` in the chat. `{ help = "...", admin = true }`: only for admins |
| `keybind` | `server.keybind{ id = "shop", name = "Shop", key = "B", down = function(p) end }` | a key on everybody's keyboard, see *Keys of a server* |
| `receive` | `server.receive("buy", function(p, what) end)` | what client.lua sent with `server.send` |
| `send` | `server.send(p, "open", 3)` | to one player's client.lua, or to a list of players |
| `broadcast` | `server.broadcast("clock", 60)` | to everybody's client.lua |
| `players` | `for _, p in ipairs(server.players()) do p:heal(1) end` | who's here |
| `player` | `local p = server.player("Bo")` | by the start of a name, a whole serial, or a number. `nil` if there's nobody |
| `split` | `local p, rest = server.split("Lady Ati 50")` | a player's name, also one with spaces, and the rest of the line |
| `say` | `server.say("Round 2", "#FFB84A")` | into everybody's chat |
| `say_as` | `server.say_as("Etna", "Welcome")` | as if somebody else had said it |
| `sound` | `server.sound(p, "files/gong.ogg", { volume = 0.8 })` | `nil` instead of `p`: everybody. See *Sounds and music* |
| `music` | `server.music(nil, "files/song.ogg")` | `server.music(nil)` ends it |
| `store` | `local s = server.store{ wins = {} }  s.wins[p.serial] = 3` | a table that's still there next time. Use the serial, names change |
| `save` | `server.save()` | writes it down now and not within five seconds |
| `spawn` | `server.spawn("HUB_01", vec(0, 1, 0), 90)` | where people start. Without anything: what's set |
| `map_spawn` | `server.map_spawn("Arena", vec(0, 1, 0))` | a spawn for one map. `true`: the map's own start, `false`: none |
| `camera` | `server.camera{ view = "third", side = 0.6 }` | how everybody sees themselves. `server.camera()` gives it back |
| `crosshair` | `server.crosshair(false)` | hides everybody's crosshair, `true` shows it again. Hit markers stay |
| `rules` | `server.rules{ pvp = false, damage = 1, voice = "near", voice_range = 20 }` | also `loot`, `roam`, `warp`. Until the server closes |
| `setting` | `server.setting("name")` | one value of server.json |
| `settings`, `set` | `server.set("players", 16)` | everything an admin can change, and changing it for good |
| `share` | `server.share("me.weather", "rain")` | for mods the players have, `together.shared("me.weather")` there |
| `start`, `stop`, `running` | `if not server.running("pvp") then server.start("pvp") end` | other scripts |
| `get` | `server.get("progress").pay(p, 25)` | what another script's server.lua returned. Its functions send as that script, so the messages reach its own client part (1.0.30) |
| `scripts`, `switch` | `server.switch("music", false)` | all scripts, and switching one so that it's remembered |
| `admins`, `bans`, `unban` | `for _, b in ipairs(server.bans()) do print(b.name) server.unban(b.id) end` | |
| `read`, `write` | `server.write("log.txt", text)` | a file in the script's own folder |
| `files` | `for _, f in ipairs(server.files("maps")) do print(f) end` | the files in a folder of the script |
| `stamp` | `if server.stamp("a.json") ~= last then reload() end` | changes whenever the file does |
| `console` | `local answer = server.console("ban Bob 24 cheating", p.name)` | a line of the server's console |
| `log` | `server.log("money", p.name, 25)` | into the server's window and its log |

| A player | Example | |
|---|---|---|
| `id`, `name`, `account`, `serial`, `address` | `p.name` | `account` is the name from their settings, `name` what everybody sees |
| `data` | `p.data.team = "red"` | a table for you, gone when they leave |
| `here` | `if p:here() then p:heal(1) end` | are they still on the server? Ask after `wait` and `after` |
| `is_admin`, `ping`, `level`, `pos`, `yaw` | `if p:level() == "FFA" and p:pos().y < -20 then p:kill() end` | `pos` is `nil` while they load |
| `health`, `max_health`, `mana`, `gold` | `if p:gold() >= 100 then p:take("gold", 100) end` | |
| `stat` | `p:stat("strength")` | also level, xp, defense, speed, dexterity, intelligence, resistance, class, model |
| `bag` | `for name, n in pairs(p:bag("item")) do print(name, n) end` | weapons and rings are a plain list of names |
| `has` | `if p:has("item", "Bomb") then end` | how many, or `false` |
| `equipped` | `p:equipped("weapon1")` | weapon1 to weapon3, ring1, ring2, item1 to item5 |
| `say`, `message`, `toast` | `p:toast("+25", "good")` | their chat, the game's text at the bottom, a note at the top |
| `send` | `p:send("open", 3)` | to their client.lua |
| `give`, `take`, `clear` | `p:give("item", "Bomb", 5)  p:take("weapon", "RAPIER")  p:clear("ring")` | kinds: weapon, ring, item, material, gold |
| `equip` | `p:equip("weapon", "RAPIER", 1)` | into that slot. An empty name takes off what's there |
| `wear` | `p:wear{ weapon1 = "RAPIER", ring2 = "ICE SPEAR" }` | the whole page at once. `worn` says when it's done |
| `set` | `p:set("max_health", 200)  p:set("strength", 40)` | `max_health` and `max_mana` hold until you set them to `nil` |
| `heal`, `hurt`, `kill` | `p:heal(0.5)  p:hurt(20, 1)` | heal takes a share, hurt a number and an element |
| `respawn` | `p:respawn()` | like after dying. `true`: to the server's spawn and not the map's |
| `to_spawn` | `p:to_spawn()` | there, but health stays as it is |
| `reload` | `p:reload()` | the level is built anew |
| `teleport` | `p:teleport(vec(0, 1, 0), 90, "HUB_01")` | `yaw` and `level` can be left out |
| `push` | `p:push(vec(0, 12, 0))` | |
| `speed`, `jump`, `gravity` | `p:speed(1.5)` | factors, 1 is normal |
| `freeze`, `god`, `noclip` | `p:freeze(true)` | `false` ends it |
| `model` | `p:model("Frog Knight")` | which character they are |
| `set_name` | `p:set_name("&4[Admin] &f" .. p.account)` | `p:set_name()` gives back their own |
| `effect` | `p:effect("EFFECTS/ICE")` | one of the game's effects where they stand |
| `set_spawn`, `spawn_point` | `p:set_spawn("Arena", vec(5, 1, 0))` | only for them. `spawn_point()` is where they'd come back now |
| `camera` | `p:camera{ view = "first" }` | goes before `server.camera`. `p:camera()` gives it back |
| `crosshair` | `p:crosshair(false)` | goes before `server.crosshair`. `p:crosshair()`: like everybody's |
| `left_handed` | `if p:left_handed() then` | their own setting, Weapon hand (1.0.25). `server.on("left_handed", function(p, left) end)`: they changed it |
| `mute`, `muted` | `p:mute(true)` | nobody hears them |
| `kick`, `ban` | `p:kick("away too long")  p:ban("cheating", 24)` | hours, or nothing for good |

## Every function of a client script

| `me.` | Example | |
|---|---|---|
| `id`, `name`, `account`, `admin` | `if me.admin() then show_button = true end` | |
| `playing`, `level`, `pos`, `eyes`, `look`, `axes`, `velocity` | `local hit = world.ray(me.eyes(), me.look(), 50)` | `axes()` gives ahead, right and up |
| `grounded`, `touching`, `swimming`, `crouching`, `frozen` | `if me.touching(0.3) then end` | `touching(reach)` feels for the floor, `grounded` is the game's word and a bit late |
| `health`, `max_health`, `heal`, `hurt`, `safe` | `me.safe(true)` | `safe`: nothing hurts them until `me.safe(false)` |
| `message` | `me.message("Round over")` | |
| `set_velocity`, `push`, `teleport` | `me.push(vec(0, 10, 0))` | `set_velocity(v, true)` keeps the feet on the ground |
| `speed`, `jump`, `gravity`, `freeze` | `me.gravity(0.4)` | factors for this script. Its end gives them back |
| `wish`, `walk_speed`, `jump_speed`, `fall_gravity`, `no_fall`, `jump_sound` | `me.set_velocity(me.wish() * me.walk_speed(), true)` | for moving somebody yourself |
| `crouch`, `crouch_key`, `reload_key` | `me.crouch(me.crouch_key(), 0.7)` | crouches for real, on the ground and in the air: hitbox, body and camera. 0.7 of the height is left |
| `act` | `me.act("magazine", 2.5)` | your body does a move with the weapon, for when you see yourself from outside |
| `feet` | `me.feet(function(what) world.sound("files/" .. what .. ".wav", me.pos(), 0.5) end)` | `what`: step, land, jump |
| `weapon`, `hand`, `swing` | `if me.weapon() == "RAPIER" then end` | |
| `model`, `picture` | `server.send("face", me.picture())` | the profile picture as text, `ui.picture(text)` shows it |
| `third_person`, `camera` | `me.camera{ view = "third" }` | |
| `zoom`, `kick` | `me.zoom(scoped and 4 or 1)` | |
| `inventory` | `me.inventory{ weapons = 3 }` | |
| `kit` | `me.kit{ health = 200, mana = 100, lend = false }` | everybody gets the same. `me.kit()` ends it |
| `highlight` | `me.highlight{ 2, 5 }` | a line around these players |
| `map_title` | `me.map_title("The Arena")` | |
| `claim`, `claimed`, `shoot`, `view`, `busy`, `inspecting`, `flat` | see *Guns and knives* | `me.flat("PRIVATEER MUSKET", 65, "BULLET_CAST")`: one of the game's own weapons takes exactly that much from a player |
| `facing_player`, `knocked` | `if me.facing_player(4, 30) then end` | is somebody closer than 4 m, within 30 degrees |

| `ui.` | Example | |
|---|---|---|
| `window` | `local w = ui.window{ title = "Shop", width = 500, draw = function(g) if g:button("Buy") then server.send("buy") end end }  w.open()` | also `w.close()`, `w.toggle()`, `w.is_open()` |
| `hud` | `ui.hud(function(g, w, h) g:write(w / 2 - 50, 20, 100, 30, "12", { align = "center", size = 24 }) end)` | always on screen |
| `crosshair` | `ui.crosshair(not scoped)` | `false` hides the player's own crosshair, the hit marker stays. Call it as often as you like. `true` and the end of the script bring it back |
| `marker` | `ui.marker(true)` | the hit marker. `true`: red, the second one: bigger |
| `toast` | `ui.toast("Saved", "good")` | |
| `image`, `picture` | `local logo = ui.image("files/logo.png")` | for `g:image(x, y, w, h, logo)` |
| `mouse` | `ui.mouse(true)` | frees the mouse without a menu |
| `typing` | `if not ui.typing() then end` | |
| `shows` | `if ui.shows("sprint") then end` | does the player want to see that? |
| `voice` | `local symbol, color = ui.voice(id)` | their microphone's symbol |

| `world.` | Example | |
|---|---|---|
| `box`, `ball`, `pillar` | `local b = world.box{ at = vec(0, 1, 5), size = vec(2, 2, 2), color = "#884422" }  b.turn(0, 45, 0)` | `solid = false`: to walk through |
| `model` | `world.model{ file = "files/statue.glb", at = vec(0, 0, 8), rotation = vec(0, 90, 0), scale = 2 }` | |
| `light` | `local l = world.light{ at = vec(0, 3, 0), color = "#FFD9A0", range = 12 }  l.glow(3)` | |
| `line` | `local rope = world.line{ width = 0.04, color = "#5A4632" }  rope.set{ me.hand(), target }` | |
| `zone` | `world.zone{ at = vec(0, 1, 0), size = vec(6, 4, 6), enter = function() server.send("in") end }` | |
| `sound`, `weapon_sound` | `world.sound("files/bell.ogg", vec(0, 2, 0), 1, { far = 60 })` | without a place it's heard everywhere |
| `effect` | `world.effect("IMPACTS/IMPACT_METAL", hit.pos)` | |
| `ray` | `local hit = world.ray(me.eyes(), me.look(), 100)  if hit and hit.player then print(hit.player) end` | |
| `screen` | `local x, y = world.screen(vec(0, 2, 0))` | where on the screen, or nothing if it's behind you |
| `shot` | `local barrel = world.shot(id, hit.pos)` | |
| `act` | `world.act(id, "pump", 0.6)` | the same as `me.act` for another player |
| `hide` | `world.hide("LEVEL/Props/CRYSTAL")` | |

| `content.` | Example | |
|---|---|---|
| `weapon`, `ring`, `item`, `material` | `content.weapon("ICE FANG", { base = "RAPIER", damage = 18 })` | |
| `edit` | `content.edit("weapon", "RAPIER", { damage = 40 })` | one of the game's own |
| `character` | `content.character("Frog Knight", { model = "files/frog.glb" })` | |
| `map` | `content.map("Arena", { model = "files/arena.glb" })` | `models = { "files/a.glb" }`: other big files that `build` or `started` use, read before the level changes. `sky_picture`, `hide`, `holes`, `nosolid`: see "The mood" and "Ripped levels" in the next chapter |
| `text` | `content.text("Lore/BOOK1", "Go away.")` | |
| `names`, `portraits` | `for _, n in ipairs(content.names("weapon")) do print(n) end` | |

## Every function of a mod

Mods of your own, in singleplayer too. The tables in the chapters above say more, this is one line to copy for each.

| | Example | |
|---|---|---|
| `game.player` | `game.player().jumpHeight = 6` | |
| `game.control`, `game.data` | `print(game.data().GOLD, game.control().PLAYER_MAX_HP)` | the save's values. Both are nil in the menu |
| `game.playing`, `game.scene` | `if game.playing() and game.scene() == "HUB_01" then print("home") end` | |
| `game.give` | `game.give("item", "Bomb", 5)` | |
| `game.equip_item` | `game.equip_item("Bomb")` | onto a free quick slot |
| `game.has`, `game.bag` | `if not game.has("weapon", "RAPIER") then game.give("weapon", "RAPIER") end` | |
| `game.bare` | `for _, s in ipairs(game.bag("weapon")) do print(game.bare(s)) end` | the name without the level and number the game keeps behind it |
| `game.teleport`, `game.go` | `game.go("HUB_01", vec(0, 1, 0), 90)` | |
| `game.heal`, `game.hurt` | `game.heal(0.5)  game.hurt(10, 1)` | |
| `game.message` | `game.message("The door is open")` | |
| `game.all` | `for _, e in ipairs(game.all("AI_simple")) do e.health = 1 end` | |
| `game.look` | `local hit = game.look(20)  if hit then print(hit.collider.name) end` | |
| `game.effect` | `game.effect("EFFECTS/ICE", game.player().transform.position)` | |
| `assets.texture`, `assets.sprite` | `local wall = assets.texture("wall.png")` | |
| `assets.sound`, `assets.play` | `assets.play("bell.ogg", vec(0, 2, 0), 0.8)` | |
| `assets.model` | `Object.Instantiate(assets.model("statue.glb")).transform.position = vec(0, 0, 5)` | |
| `assets.portrait` | `local face = assets.portrait("knight.glb", 20)` | a picture of a model, turned by so many degrees |
| `assets.bundle` | `local prefab = assets.bundle("things"):LoadAsset("Lamp")` | |
| `assets.paint` | `local dots = assets.paint(8, 8, function(x, y) return x / 8, y / 8, 1, 1 end, true)` | |
| `assets.replace_texture`, `assets.replace_sound` | `assets.replace_sound("name of the clip", "mine.ogg")` | |
| `assets.forget` | `assets.forget("wall.png")` | the file is read again the next time |
| `content.weapon`, `content.ring`, `content.item`, `content.material` | `content.item("Tea", { base = "Bomb", use = function() game.heal(0.5) return true end })` | |
| `content.edit` | `content.edit("ring", "FLAME FLARE", { cost = 2 })` | |
| `content.recipe` | `content.recipe{ needs = { "Star Iron", "Star Iron", "Star Iron" }, gives = { "item", "Bomb", 5 } }` | |
| `content.loot`, `content.shop` | `content.loot{ from = "MUMMY", kind = "item", name = "Bomb", chance = 20 }` | |
| `content.drop`, `content.give` | `content.drop("weapon", "RAPIER", vec(0, 1, 3))` | |
| `content.enemy` | `content.enemy("MUMMY", { health = 300, scale = 1.5 })` | |
| `content.class`, `content.dialog`, `content.text` | `content.text("Weapons/RAPIER", "Pointy Thing")` | |
| `content.names`, `content.find` | `if content.find("weapon", "RAPIER") then print("it exists") end` | |
| `maps.add`, `maps.go`, `maps.gate`, `maps.current` | `if maps.current() ~= "Old Cellar" then maps.go("Old Cellar") end` | |
| `map:box`, `map:ball`, `map:pillar`, `map:ramp`, `map:room` | `map:box(vec(0, 0, 0), vec(20, 1, 20), { color = "#554433", surface = "STONE" })` | inside `build` |
| `map:model`, `map:put`, `map:drop` | `map:model("cellar.glb", vec(0, 0, 0), { scale = 1 })` | |
| `map:light`, `map:sun` | `map:sun(vec(50, 30, 0), { color = "#FFE0B0" })` | |
| `map:zone`, `map:use`, `map:exit` | `map:zone(vec(0, 1, 5), vec(4, 4, 4), function() game.message("Cold in here") end)` | |
| `ui.window`, `ui.hud`, `ui.toast` | `ui.window{ key = "F5", title = "Mine", draw = function(g) g:text("Hello") end }` | |
| `ui.open`, `ui.close` | `if ui.open() then ui.close() end` | is a menu open? And closing it |
| `ui.copy`, `ui.paste` | `ui.copy(game.scene())` | |
| `config`, `saved` | `local cfg = config{ speed = 5 }  local mine = saved{ visits = 0 }` | the first is the same in every save, the second belongs to one save |
| `mods.get` | `local together = mods.get("lunacid.together")` | another mod |
| `core.undo` | `core.undo(function() Time.timeScale = 1 end)` | runs when your mod is switched off or read again |

And the small helpers, which server scripts have as well:

```lua
print(clamp(12, 0, 10))                                   -- 10
print(lerp(0, 100, 0.25))                                 -- 25
print(round(3.14159, 0.01))                               -- 3.14
print(approach(5, 10, 2))                                 -- 7, never past the goal
print(keys{ b = 1, a = 2 })                               -- { "a", "b" }
print(contains({ "red", "blue" }, "blue"))                -- 2, its place, or nil
print(filter({ 1, 5, 9 }, function(v) return v > 3 end))  -- { 5, 9 }
print(map({ 1, 2 }, function(v) return v * 2 end))        -- { 2, 4 }
print(split("a,b,c", ","))                                -- { "a", "b", "c" }
print(trim("  hi "))                                      -- "hi"
print(json.decode(json.encode{ level = 3 }).level)        -- 3
```

## Whole examples

Small scripts to copy. Each is a folder in `scripts/` with a `resource.json` like `{ "name": "Race", "server": "server.lua", "client": ["client.lua"] }`.

**Two teams that only hear each other**

```lua
-- server.lua
local function team(p, name) p.data.team = name p:toast("You're " .. name, name == "red" and "#FF5A5A" or "#6AA0FF") end
server.on("join", function(p)
  local red = #filter(server.players(), function(o) return o.data.team == "red" end)
  team(p, red * 2 < #server.players() and "red" or "blue")
  local marks = server.get("highlight") if marks then marks.team(p, p.data.team) end
end)
server.on("voice", function(from, to) return from.data.team == to.data.team end)
server.on("died", function(p, killer) if killer and killer.data.team == p.data.team then killer:kick("shooting your own team") end end)
```

**A race with a clock**

```lua
-- server.lua
local best = server.store{ times = {} }
server.receive("finished", function(p, seconds)
  if type(seconds) ~= "number" or seconds < 5 then return end              -- never believe a number from a client: nobody is that fast
  local old = best.times[p.serial]
  if not old or seconds < old then best.times[p.serial] = seconds server.say(p.name .. ": " .. round(seconds, 0.01) .. " s, a new best") end
end)

-- client.lua
local since
on("level", function(name)
  if name ~= "Track" then return end
  world.zone{ at = vec(0, 1, 0), size = vec(4, 4, 1), leave = function() since = time() end }
  world.zone{ at = vec(80, 1, 0), size = vec(4, 4, 1), enter = function() if since then server.send("finished", time() - since) since = nil end end }
end)
ui.hud(function(g, w) if since then g:write(w / 2 - 60, 24, 120, 34, string.format("%.1f", time() - since), { align = "center", size = 26 }) end end)
```

**A bow you can look through**

```lua
-- client.lua
local near = false
on("weaponBlock", function(weapon, stage)
  if weapon.name:find("BOW") then near = stage == 0 end
end)
on("weaponSwapped", function() near = false end)
on("update", function()
  me.zoom(near and 2.5 or 1)
  ui.crosshair(not near)
end)
```

**A shop key and a menu**

```lua
-- server.lua
local PRICES = { ["Health Vial"] = 20, Bomb = 35 }
server.keybind{ id = "shop", name = "Shop", key = "B", down = function(p) p:send("shop", PRICES, p:gold()) end }
server.receive("buy", function(p, what)
  local price = PRICES[what]
  if not price or p:gold() < price then return p:toast("You can't buy that", "bad") end
  p:take("gold", price) p:give("item", what)
end)

-- client.lua
local prices, gold = {}, 0
local w = ui.window{ title = "Shop", width = 420, draw = function(g)
  g:note("You have " .. gold .. " gold")
  for _, name in ipairs(keys(prices)) do if g:item(name, { right = tostring(prices[name]) }) then server.send("buy", name) end end
end }
on("shop", function(p, g) prices, gold = p, g w.toggle() end)
```

**A singleplayer mod: harder nights**

```lua
-- main.lua of a mod
local cfg = config{ more = 1.5 }
events.on("enemyStarted", function(enemy) enemy.health = enemy.health * cfg.more enemy.health_max = enemy.health end)
events.on("enemyDied", function(enemy) if math.random() < 0.2 then content.drop("item", "Health Vial", enemy.transform.position) end end)
events.on("xpGained", function(amount) return amount * cfg.more end)
ui.window{ key = "F4", title = "Harder nights", draw = function(g) cfg.more = g:slider("How much harder", cfg.more, 1, 5, 0.1, "x", 1.5) end }
```

## Your own maps, gear and characters on a server

Everything goes into one script: the files into its folder, `client.lua` says what they are, `server.lua` says who gets them.
Players download it all when they join. `scripts/example-content` has one of each.

    -- client.lua
    content.weapon("ICE FANG", { base = "RAPIER", name = "Ice Fang", damage = 18, tint = "#88CCFF", model = "files/fang.glb" })
    content.ring("COLD MOON", { base = "ICE SPEAR", name = "Cold Moon", damage = 10, cost = 5, icon = "files/moon.png" })
    content.item("Moon Biscuit", { base = "Health Vial", icon = "files/biscuit.png", use = function() me.jump(2.5) return true end })
    content.character("Frog Knight", { portrait = "files/frog.png" })
    content.map("Arena", { model = "files/arena.glb", spawn = vec(0, 1, 0), sky = "#101018", music = "files/arena.ogg" })

    -- server.lua
    server.spawn("Arena", vec(0, 1, 0))
    server.on("join", function(player) player:give("weapon", "ICE FANG") player:model("Frog Knight") end)

- **base** is the game's thing it starts from. Names are in F1 or with `content.names("weapon")`. Weapon and ring names are in capitals, and names can't contain digits, `|`, `/` or `_`.
- **Weapons, rings, items** take the same values as in the chapter about `content`: damage, reach, cooldown, element, cost, hold_time, recipe and so on.
- **Models** are .glb files. In Blender: File > Export > glTF 2.0, format *glTF Binary*, with *+Y up*. One unit is one metre.
- **Maps**: the easy way is the next chapter. In a script of your own, `content.map("Arena", { model = "files/arena.glb" })` does the same. Or build it from boxes with `build = function(map) ... end`, or both: the model for the walls, `build` for lights, zones, exits and things to use. `map:exit(at, size, "HUB_01")` leads back out.
- **Characters**: a portrait like the game's own (upright, face in the upper half) is enough, the body is made from it. With `model = "files/frog.glb"` others see your own model instead, and the portrait can be left out: one is taken of the model. A model with bones walks, runs, crouches, swings and aims like everybody else; the bones are found by their names (Mixamo, Unreal, Valorant, VRM, Blender), in whatever pose and size it comes. Without bones it just stands there.
- **content.edit("weapon", "RAPIER", { damage = 40 })** changes one of the game's own, only on your server.

### Playermodels: the characters script

Drop a `.glb` into `LunacidServer/scripts/characters/models`, save, done: it's in everybody's F3 menu. A `.png` with the same name
is its picture. `models/names.json` gives it a nicer name and says who made it: `{ "frog": { "name": "Frog Knight", "by": "somebody" } }`,
also `"scale": 1.1`, and `"arms": 0.7` when its sleeves hide the weapon.
In first person you see the arms of that model. They need bones for the fingers to hold things nicely (index, middle, ring, pinky, thumb, 1 to 3). Hair, skirts, capes, ribbons, tails and ears swing by themselves when they have bones of their own. Which ones is read from the springs of a VRM file
(rename the .vrm to .glb), in all other files from the names of the bones: `Hair_L_01`, `Skirt_Back_02`, `Tail1`, `Cape_01`, `Ear_L`. Without such bones nothing swings.
What somebody picks is kept by serial. Smaller files join faster: textures of 1024 are plenty.

### Guns and knives: the arsenal script

`scripts/arsenal/client/weapons.lua` is one table with everything: damage by distance and body part, rate, magazine, spread, recoil,
zoom, where it sits in the hand. Change a number, save, and everybody has it. `client/tracks.lua` has every
movement as a list of moments. `server.lua` has the switches at the top.
How a model has to look is in `scripts/arsenal/README.txt`.

To make a weapon like that in a script of your own:

    content.weapon("BOOM STICK", { base = "RITUAL DAGGER", name = "Boom Stick", hold = "rifle",       -- rifle, pistol, knife or heavy (both hands on a shaft): how the others see you hold it
      model = { file = "models/boom.glb", grip = true, position = vec(0, 0, 0), scale = 1 },          -- grip: metres, seen from the fist, z ahead
      left_hand = { position = vec(0, 0.03, 0.25), rotation = vec(-90, 0, 0) } })
    me.claim({ "BOOM STICK" }, { fire = function(down) if down then boom() end end, second = function(down) end })

| | |
|---|---|
| `me.claim(names, { fire, second })` | the game does nothing with these weapons any more, you hear both mouse buttons. `me.claimed()`: is one in the hand? |
| `me.shoot{ weapon, dir, range, radius, tiers, back, monsters }` | one bullet or stab. `tiers = { { 30, 160, 40, 34 }, ... }`: up to 30 m, damage to the head, body, legs, for somebody with 100 health. Returns `kind` ("wall", "thing", "player"), `pos`, `player`, `zone`, `distance`, `material` (stone, metal, wood, dirt, glass, water, flesh, cloth; on maps without tags it goes by the names of the materials). `quiet = true`: sparks, no sound |
| `on("landed", f)` | f(player, weapon, zone, killed): your bullet did hurt them. `on("hit")` tells the other side: from, damage, died, weapon, zone |
| `me.view.pose(at, turn)` | every frame: where the fist sits, seen from the eyes |
| `me.view.turn(at, turn)` | any weapon, also the game's, moved on top of what the game does. Nothing given: back |
| `me.view.part(name, at, turn)` | a piece of the model by its name in Blender. `me.view.left(at, turn)` `me.view.show(on)` `me.view.point(name)` |
| `me.view.arm(a, b, k)` | the left hand by itself: `{ "gun", place, degrees }` from where it holds the weapon, or `{ "eye", ... }` seen from the eyes. With two and a number from 0 to 1 it's on the way between them |
| `me.view.trigger(at)` | where the right index finger lies, `vec(0, 0.02, 0.05)` seen from the fist: the trigger. The thumb goes along the gun then. Nothing given: a fist. With an open hand (`me.view.open`) the index finger stays bent while the others let go, for a ring that spins on it (1.0.24) |
| `me.view.handle(list)` | the real shape of the handle in the right fist, so that palm and fingers lie on it instead of going through: a flat list, five numbers a slice from the bottom up, in metres from the middle of the fist: how high, ahead from and to, out of the palm from and to. Nothing given: a fist. A character of the game without its own model keeps the game's hand (1.0.28) |
| `me.view.right(at, turn)` `me.view.open(right, left)` | the right hand lets go this far; 0 a fist, 1 flat |
| `me.view.mirror(on)` `me.left_handed()` | write everything for the right hand. For left-handed players `true` mirrors the picture of your weapon and both hands, `me.view.point` follows, aiming and hits stay the same. If your script never calls it, their setting (Settings > Gameplay > Weapon hand) decides. The server can read it and say so: `p:left_handed()`. Others see them left-handed. Needs 1.0.25 |
| `me.aim_toggle("sights")` `me.aim_toggle("scope")` | how they want to aim: `true` is one press on and one press off, `false` is hold. Their own setting, Settings > Server settings > Aiming. Needs 1.0.26 |
| `me.view.trail(on, "TIP", color, width)` | a streak behind a point of the model |
| `left_hand = { model, at, turn, scale, link, links }` | the left hand holds something too, and a chain of links between the points END and END_LEFT |
| `inspect = { seconds = 4 }` in `content.weapon` | you show it yourself: `me.inspecting()` says how many seconds they've been looking. The key stays theirs. `hold = { 2, 3 }` beside it: while they hold the key it goes round from second 2 to 3 (the same picture at both), with `rock = true` slowly back and forth |
| `inspect = "karambit"` in `content.weapon` | how it's shown when a player inspects it: `karambit` (turns the piece MODEL), `butterfly` (BLADE and HANDLE), `gun` or `sword`. The key and the animation are the player's own, F10 > Settings > Keys, and work with every weapon |
| `me.busy(on)` `me.inspecting()` | every frame while your weapon does something and can't be inspected; is somebody looking at it right now |
| `me.third_person()` | are they looking over their own shoulder? That's the player's choice (X goes round: first person, over the left shoulder, over the right one; F10 > Settings > Camera). Aiming, bullets and `me.axes()` go to what the crosshair is on either way, and `me.view.point("MUZZLE")` is the barrel everybody sees |
| `me.camera{ view, side, height }` | decides it for them while your script runs, the same as `server.camera`. `me.camera()` gives it back |
| `me.act(what, seconds, { mag, load })` | your own body does a move with the weapon, for when you see yourself from outside: `equip`, `unsheathe`, `flip`, `magazine`, `drum`, `break`, `shell`, `bolt`, `lever`, `pump`. `aim` stays until `lower`, `stab` makes the next swing one: a karambit, or anything else whose blade hangs below the fist, hooks upwards from 1.0.24 on. `mag`, `load`: where the magazine is and what loads it, seen from the fist |
| `me.inventory{ weapons = 3, settings = false }` | changes the inventory while your script runs: a third place for a weapon, no settings page. Without it the inventory is the game's own. `me.inventory()` gives it back |
| `me.highlight{ 2, 5 }` | a coloured line around these players, only where they can be seen. Call it again when the list changes, `me.highlight()` ends it. Each player picks the colour under F10 > Settings > Server settings, which shows it while a script uses this. Needs 2.45.0 |
| `me.map_title("The Arena")` | the big name in the middle when a map loads. `""` shows nothing at all, without the bars too. Set it once, or for each map in `on("level")`: the game shows it three seconds after a map begins. `me.map_title()` gives the game's own back from the next map on. Needs 2.47.0 |
| `me.zoom(2.5)` `me.kick(up, right)` `me.swing()` `me.axes()` | closer, recoil, swinging arms for the others, and the directions ahead, right, up |
| `world.shot(id, at)` | that player's arms jump, and you get the place where their barrel ends. `at` is what they hit: their gun points there |
| `world.act(id, what, seconds, { mag, load })` | the same for that player's body. Your server script has to tell the others |
| `world.sound(file, at, volume, { pitch, far })` | far: how many metres away it can still be heard |
| `content.portraits()` | everybody there is to be: `{ name, image, new }` |

## Your own maps, step by step

You need Blender (free) and the script `maps`, which is in `LunacidServer/scripts` already. No Lua.

**1. Build it.** One Blender unit is one metre and a player is about 2 m tall: doors 2.5 m, corridors 3 m, a step at most 0.3 m.
Every mesh is solid. Faces are visible from the front only, so if a wall is invisible in the game, select it in Edit Mode and press Shift+N.
Textures belong into *Base Color* of the material (Principled BSDF) and are packed into the file by the export. Small ones, 128 or 256 pixels, look most like Lunacid.

**2. Say where people start.** *Add > Empty > Arrows*, press F2, call it `SPAWN`, put it on the floor. Several are fine (`SPAWN.001` and so on).

**3. Name what should do something.** Blender's endings like `.001` don't matter.

| Name of the object | |
|---|---|
| `SPAWN` | people start here, looking along Blender's -Y |
| `LIGHT` or `LIGHT #FF8040` | a light; its scale is how far it reaches. `Light_Lamp` or `LightFixture` are ordinary objects (from 1.0.34) |
| `NOSOLID` ... | you can walk through it: banners, grass |
| `HIDDEN` ... | invisible but solid: borders |
| `EXIT HUB_01` | a box as big as the door. Whoever walks in goes to that level or map |
| `ITEM Bomb` `WEAPON RAPIER` `RING ICE SPEAR` | something to pick up. The names are in F1 |

**4. Export.** *File > Export > glTF 2.0*. Format: **glTF Binary (.glb)**. Under *Transform*: **+Y Up** on. Under *Data*: **Compression off**. Call it `arena.glb`. It may be as big as you like, but everybody downloads it once.

**5. Put it on the server:** `LunacidServer/scripts/maps/maps/arena.glb`

**6. Switch it on**, once, in F5 > Scripts or in the server's window: `start maps`. From then on the server notices new and changed files by itself, a few seconds after you've saved them.

**7. Play it.** In the chat, as an admin:

    /map                which maps there are
    /map arena          everybody goes there, and starts there from now on
    /map FOREST_A1      works with the game's own levels too. /map sewer is enough if only one fits
    /map off            back to the usual place

The server remembers the map after a restart. Players get it by themselves, also while they play.
You may leave a test on while you work: export over the old file, and a moment later you're standing in the new version.

**The mood** goes into a file with the same name, `arena.json`. Leave out what you don't need:

    {
      "sky": "#0B0A12",
      "light": "#4A4656",
      "fog": ["#0B0A12", 30, 120],
      "sun": "#B8B4E0",
      "music": "arena.ogg",
      "scale": 1,
      "spawn": [0, 1, 0],
      "yaw": 90
    }

`light` is how bright the shadows are. `fog` is the colour, where it begins and where nothing is visible any more. `"fog": false` and `"sun": false` switch
them off, for caves. The music lies in the same folder. `spawn` is for maps without a `SPAWN` object.

**A picture as the sky** (from 1.0.34): `"sky_picture": "clouds.jpg"`, a .jpg or .png in the same folder, twice as wide as high, the horizon in the middle
(a 360 degree panorama). `sky` stays the colour for whoever has an older version. Fog doesn't cover the picture, so give the fog the colour of the horizon.

**Ripped levels** (from 1.0.34) often bring things nobody should see. These lists take names from the file as Blender shows them, `*` stands for anything:

    {
      "hide":    ["SkyDome*", "Waterfall_*"],
      "holes":   ["Leaves_*", "Decal_*"],
      "nosolid": ["Clouds_*"]
    }

`hide` are objects that stay out, with everything below them. `holes` are materials whose see-through parts should be cut out: leaves, signs, painted clouds
that otherwise look like solid cards. `nosolid` are objects you can walk through. Blender's importer for Unreal levels also leaves one extra copy of everything
in the middle of the map (first in every group called `...-GRP`): those stay out by themselves.

**What things are made of** (from 2.17.0). Metallic, roughness, normal map, emission and transmission of Blender's Principled BSDF come along in the
`.glb` by themselves. Or say it in `arena.json`, by a word in the name of the material:

    {
      "materials": {
        "floor":  { "gloss": 0.9 },
        "pipe":   { "metal": 1, "gloss": 0.7 },
        "lamp":   { "glow": "#FF8040", "strength": 2, "pulse": 0.3 },
        "window": { "glass": 0.3, "gloss": 1 }
      }
    }

`metal`, `gloss`, `reflect`, `pulse` and `glass` go from 0 to 1 (`glass` is how solid it looks), `strength` from 0 to 8. In scripts,
`world.model` takes the same list as `materials`, and a mod can use `core.dress(model, "floor", { gloss = 0.9 })`, which returns how many parts it found.

**With a script.** Another server script can use the same maps:

    server.command("arena", function(player)
      player:teleport(vec(0, 1, 0), 0, "arena")            -- only this player
    end)

**When it doesn't work**

- *There's no map called ...*: the file isn't in `scripts/maps/maps`, or its name has letters other than A to Z, digits, spaces, `_` and `-`.
- You fall forever: there's no `SPAWN`, or no floor under it.
- Everything is huge or tiny: select all in Blender, *Ctrl+A > Scale*, export again, or set `scale` in the .json.
- Something is missing: compression was on, or it was hidden in Blender. What a map couldn't load is in the F8 console.

`FFA.glb` with `FFA.json` is an example: `/map FFA`.

**Where people start** you can also decide in the game, as an admin: `/setspawn` makes the place where you stand the spawn of
that map (`/setspawn off` takes it back), `/setserverspawn` makes newcomers start on this map, right there. Every map keeps its
own, and who dies comes back on the map they were on. `/bring NAME` or `/bring all` fetches people from any map to you.
`/noclip` is flying like in CS2: where you look, Space up, crouch down, Shift fast, through everything; again to stop, and with a name for
somebody else. The script `nofalldamage` keeps falls from hurting on the maps in its `client.lua`, only FFA at first.

## Small helpers

`vec(x, y, z)`, `clamp`, `lerp`, `round(v, step)`, `approach(v, goal, step)`, `copy`, `map`, `filter`, `contains`, `keys`, `count`, `split`, `lines`, `trim`, `class()`, `components(object, "Light")`, `json.encode`, `json.decode`, `core.read(path)`, `core.write(path, text)`, `core.files(folder, "*.png")`, `core.undo(function() end)` to clean up when your mod is reloaded.

## What isn't possible

- Hooking the inside of Unity's engine. Everything the game's own code does can be hooked.
- New shaders from text. They need a Unity asset bundle.
- Some rarely used parts of Unity were cut out when the game was built. What's listed in *Game classes.html* is there. Fog, sky and ambient light were cut out too, but `RenderSettings` works through the core.
- Lua mods can do whatever a DLL mod can, including reading and writing files. Only install ones you trust.
- Lua is slower than C#. A few hundred things per frame are fine, a loop over every pixel of a big picture isn't.

## Autocomplete in Visual Studio Code

Install the extension **Lua** by sumneko, open your mod's folder and add the `docs/autocomplete` folder under *Lua > Workspace: Library* in its settings. Then `game.`, `content.` and every class of the game complete themselves.


## Performance, light and the weapon's lens

A server weapon is seen through three quarters of the "Weapon field of view" from 16 cm further away; the game's own weapons get the setting as it is.

What F10 > Settings shows here is everybody's own. *General > Stats overlay*: FPS, 1% low, time per frame, load, temperature, power and memory of CPU
and GPU, and the ping; where, how big and in which colours. *Video > Rendering*: what draws the picture (Direct3D 11, that can't be switched),
reflections in the floor, glow, shade in corners, smooth edges, shiny weapons, and what the game does with lamps, shadows and textures.
Settings > Camera has both fields of view: the one of the world, and the "Weapon field of view" of what you hold.
Hold the camera key (X) and the mouse goes around you without turning you; a short press goes on to the next view.

The mouse is read and the head turned for every picture, not 50 times a second like in the game, and the camera's bobbing and
shaking is glided between those steps as walking already was. `core.steer().On = false` gives the game's way back.

From Lua: `core.gauge()` has `Fps`, `Low`, `Frame`, `Cpu`, `CpuGame`, `CpuHeat`, `Gpu`, `GpuHeat`, `GpuWatt`, `GpuClock`, `Vram`, `Ram`, `RamGame`; -1
is what the PC doesn't tell. `core.shine()` has `Mirror`, `Blur`, `Glow`, `Shade`, `Metal`, `Smooth`. `core.lens():Through(point)` says where the
world has to draw something that belongs on the weapon.

## Keys of a server

A server can put keys of its own on everybody's keyboard. They show up under F10 > Settings > Server settings while somebody is there; every
player can move them, and the server remembers where to, by serial (`data/scripts/server-keybinds.json`). In the F8 console they can put any number of further keys on it, `bind n +shop`: the `id` or the name is what to type, `actions` lists them.

```lua
-- on the server: hears about the key
server.keybind{ id = "shop", name = "Shop", key = "B", help = "Buy things", down = function(player) open_shop(player) end }

-- in a client script: for what only happens on the screen
keybind{ id = "board", name = "Scoreboard", key = "TAB", override = true, down = function() shown = true end, up = function() shown = false end }
```

`key` is a name like `TAB`, `G`, `F3` or `MOUSE4`. With `override = true` the key does nothing else of the player's while they play there; a green
gem marks it in both lists. Esc, F1, F6, F8 and F10 can't be used. The script `scoreboard` is an example: hold TAB.
`ui.mouse(true)` frees the mouse without a menu while your key is held; walking goes on.

## People of the game who say something else

In a client script:

```lua
-- no conversation at all, this happens instead
talk("SHERYL", { open = function() server.send("visit") end })

-- the game's own window with your words and two answers on the right
talk("ETNA", { level = "HUB_01", text = "Hello there!", yes = "Go to FFA", no = "Stay Here",
  answer = function(yes) if yes then server.send("fight") end end })

-- up to twelve answers, one above the other. Closing the window counts as the last one
talk("CLIVE", { level = "HUB_01", text = "Where to?", choices = { "Bind", "Haven", "Stay Here" }, answer = function(n) server.send("travel", n) end })
```

The first thing is a part of the name the game has for them. `level` leaves the others alone, `name` writes another name over the window.
It ends with the script.

Somebody of your own, a model or only a voice, talks in the same window (since 1.0.31):

```lua
dialogue{ name = "Old Tom", text = "The well is deep.", choices = { "How deep?", "Farewell" }, voice = "sounds/tom.ogg",
  answer = function(n) if n == 1 then server.send("deeper") end end }
```

It answers `true` when it's on the screen, and `false` when there's no window to be had, because a menu is open for example. The last answer closes the window. After another one it stays open for two seconds: say the next thing by then. `dialogue(false)` closes it. `voice` is heard a syllable at a time while the letters come.

## Voice chat

Everybody on a server can talk. F10 > Settings > Voice chat, also in the main menu, has the microphone, the key (B at first) and how it works: hold the key, press it
on and off, or always open. The symbol next to a name, over the head and on the scoreboard: a microphone with waves is speaking, one without can
speak, a crossed one has none or keeps it off, a red one is muted by you (F10 > Players).

Who hears whom is the server's choice, in its `server.json` or under F5 > Settings:

| `"voice"` | |
|---|---|
| `"all"` | everybody hears everybody, on every map |
| `"near"` | only who's on the same map and closer than `"voice_range"` metres, out of the mouth of whoever speaks |
| `"off"` | nobody |

A script can decide it for each two players, and that goes before `"all"` and `"near"`. `"off"` stays off. It's asked while somebody talks, five times a second at most for each two:

```lua
-- a radio for the team, everybody else has to stand close
server.on("voice", function(from, to)
  if from.data.team ~= nil and from.data.team == to.data.team then return true end      -- hears it wherever they are
  return 15                                                                              -- out of their mouth, up to 15 m
end)

server.on("voice", function(from, to) if from:health() <= 0 and to:health() > 0 then return false end end)     -- the dead don't talk to the living
server.on("voice", function(from) if from.data.shouts then return 60 end end)                                 -- a louder voice, further away
server.rules{ voice = "near", voice_range = 12 }                                                              -- the same for everybody, until the server closes
```

The players' game follows by itself: with a number the voice comes out of the body, with `true` it's the same everywhere. The microphone itself, its loudness and muting
somebody are always the player's own, a server can't switch a microphone on. Players need 1.0.23 for distances a script gives.

`/mute NAME` and `/unmute NAME` are for admins; in a script that's `player:mute(true)`, `player:mute(false)` and `player:muted()`. A client script
sees it in `players()` as `.voice` ("speaking", "idle", "none" or "muted"), and `ui.voice(id)` gives the symbol and its colour for `g:image`.

## Sounds and music from the server

The script `music` does it without a line of Lua: put .ogg, .mp3 or .wav into `LunacidServer/scripts/music/files`, then `/music NAME`, `/music off`,
`/sound NAME` or `/sound NAME PLAYER`. In a script of your own the files have to be among its `"files"` in resource.json:

```lua
server.music(nil, "files/song.ogg", { volume = 0.7, loop = true, fade = 2 })   -- nil: everybody, also who joins later. Or a player, or a list
server.music(nil)                                                              -- ends it
server.sound(player, "files/gong.wav", { volume = 1, pitch = 1.2 })
local s = server.sound(nil, "files/fire.ogg", { at = vec(3, 1, 8), far = 25, loop = true })
s.stop()
```

There's one piece of music at a time. While it plays the game's own is quiet, and how loud it is depends on everybody's own music setting.

## Money, locks, the shop: `progress`, `shop`, `scoreboard`, `hub`

`progress` keeps everybody's money, kills, deaths, playtime and unlocked weapons by serial in `data/scripts/progress.json`. What a kill pays and
what everybody starts with is at the top of its `server.lua`. A weapon that isn't unlocked is taken out of the bag again, wherever it came from.
`/give NAME weapon PRIME VANDAL BLUE`, `/give NAME item Health Vial 3`, `/give NAME ring TORNADO` and `/give NAME money 100` are for admins.

`shop` has its shelves and prices at the top of `server.lua`: weapon, price, picture. A new weapon of the arsenal needs a line there to be sold.

Another script gets at all of it:

```lua
local p = server.get("progress")
p.pay(player, 25)  p.unlock(player, "BAYONET")  print(p.of(player).money, p.owns(player, "BAYONET"))
```

With `"lend": false` in `data/scripts/pvp.json` the PvP mode only sets health, mana and speed, and everybody carries what's theirs. The numbers in
`arsenal/client/weapons.lua` are then exactly what a hit takes, however much health the rules give.

## Weapons that shine and glow

A `.glb` can have coats over its paint: more meshes with the same shape, in nodes whose name starts with `COAT_`, whose material says in its extras
(Blender: custom properties, exported with "Custom Properties" on) `coat = "shine"` with `gloss` from 0 to 1, or `coat = "glow"`. Shine reflects a small
photo studio that only weapons see (`src/Studio.cs`), in the colours of its picture: gold needs a golden one, dark spots don't shine. Glow is light, and
blooms with Settings > Video > Rendering > Glow of bright things.

## When it stutters

The log (`BepInEx/LogOutput.log`) gets a line at most once a minute when pictures got stuck: how many, for how long, how much memory was thrown away
and which scripts took the most time. The memory is tidied in slices of a millisecond; that needs the line `gc-max-time-slice=3` in
`LUNACID_Data/boot.config`, which is put there by itself on the first start and counts from the second. The word `off` in
`BepInEx/config/lunacid.smooth.txt` takes it out again.

## Vulkan

The game was built for Direct3D 11 only. Settings > Video > Rendering can fetch DXVK 2.7.1 from its own page on GitHub, which draws Direct3D 11
through Vulkan. The choice counts from the next start. `BepInEx/patchers/LunacidVulkan.dll` loads it before the engine opens Direct3D, from
`BepInEx/vulkan`; the original files stay as they are. If the game doesn't come up with it, the start after that is Direct3D 11 again.
