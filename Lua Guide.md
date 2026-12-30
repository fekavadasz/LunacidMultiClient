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
| `map:zone(at, size, enter, leave)` | Calls `enter(map)` when the player walks in |
| `map:use(object, "Open", f)` | Something to interact with |
| `map:exit(at, size, level, spawn, yaw)`, `map:drop(kind, name, at)` | |
| `map:navigation()` | Where enemies can walk. Happens by itself after `build` |
| `map.root`, `map.player`, `map.control` | |

- One unit is one metre. The player is about two metres tall.
- From Blender: export as **glTF Binary (.glb)** with the textures inside. Unity asset bundles work too: `map:model(assets.bundle("level"):LoadAsset("Level"))`
- Surfaces decide what footsteps and hits sound like: ASH, DEAD, DIRT, FIRE, FLESH, GHOST, MAGIC, METAL, PAPER, SLIME, SNAIL, SNOW, STONE, WATER, WOOD.
- To find something worth borrowing, go to a level and type `map(game.all("AI_simple"), function(e) return e.name end)` into the console.
- Saving inside a map works. Without the mod the save opens in the borrowed level.
- With Lunacid Together everybody needs the same map.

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

`LunacidServer` is a program of its own. It doesn't need the game, a graphics card or Steam, only Windows 10 or 11.

**From the game:** main menu > *Host a server*, pick one of three, *Start and join*. You're its first admin.

- *Share a save*: friends come into the world of one of your saves, where you saved it, each with a character of their own. The save is copied to `BepInEx/hosting/save copies` first and only changes with *Save into this slot*.
- *Temporary server*: nothing people do there is kept, only the settings on the page.
- *Saved servers*: every folder beside LUNACID.exe with a `server.json` in it. *Save a basic server* makes a new one, with the admin menu and the script `welcome` to start from.

The program for all of them is in `BepInEx/server-program` and comes with the client. A saved folder has its own copy for `start-server.cmd`: `start-server.cmd` takes a newer one from there by itself, as long as the folder is beside LUNACID.exe. A folder saved before 1.0.10 needs the new `start-server.cmd` from there once, and on another PC you copy the program over by hand.

**On a server PC:** copy the server's folder (a saved one, or `LunacidServer`) there and start `start-server.cmd` (or `LunacidServer.exe` in cmd). Forward
the UDP port (27777) in the router. Type `serial` in your F8 console, click it to copy, and in the server's window: `admin add YOUR-SERIAL`. From then on you can do everything
from inside the game with **F5** (the script `admin`).

    LunacidServer.exe --port 27778 --name "Second server" --dir D:\\servers\\two      several on one PC
    sh start-server.sh                                                              on Linux, with the Linux program LunacidServer beside it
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

Events, all with the player first:

| | |
|---|---|
| server | `spawn` (somebody moved the server's spawn: { level, at, yaw }) `join` `leave` `connect` (before they're in: { name, serial, address, mods }; return a text to refuse) `ready` (their client.lua runs) `chat` (text; return false to swallow it, a text to change it) `died` (killer or nil) `respawn` `hit` (attacker, damage, died) `level` (name) `inventory` `admin` `tick` (dt) `start` `stop` |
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

    content.weapon("BOOM STICK", { base = "RITUAL DAGGER", name = "Boom Stick", hold = "rifle",       -- rifle, pistol or knife: how the others see you hold it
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
| `me.view.trigger(at)` | where the right index finger lies, `vec(0, 0.02, 0.05)` seen from the fist: the trigger. The thumb goes along the gun then. Nothing given: a fist |
| `me.view.right(at, turn)` `me.view.open(right, left)` | the right hand lets go this far; 0 a fist, 1 flat |
| `me.view.trail(on, "TIP", color, width)` | a streak behind a point of the model |
| `left_hand = { model, at, turn, scale, link, links }` | the left hand holds something too, and a chain of links between the points END and END_LEFT |
| `inspect = { seconds = 4 }` in `content.weapon` | you show it yourself: `me.inspecting()` says how many seconds they've been looking. The key stays theirs. `hold = { 2, 3 }` beside it: while they hold the key it goes round from second 2 to 3 (the same picture at both), with `rock = true` slowly back and forth |
| `inspect = "karambit"` in `content.weapon` | how it's shown when a player inspects it: `karambit` (turns the piece MODEL), `butterfly` (BLADE and HANDLE), `gun` or `sword`. The key and the animation are the player's own, F10 > Settings > Keys, and work with every weapon |
| `me.busy(on)` `me.inspecting()` | every frame while your weapon does something and can't be inspected; is somebody looking at it right now |
| `me.third_person()` | are they looking over their own shoulder? That's the player's choice (X goes round: first person, over the left shoulder, over the right one; F10 > Settings > Camera). Aiming, bullets and `me.axes()` go to what the crosshair is on either way, and `me.view.point("MUZZLE")` is the barrel everybody sees |
| `me.camera{ view, side, height }` | decides it for them while your script runs, the same as `server.camera`. `me.camera()` gives it back |
| `me.inventory{ weapons = 3, settings = false }` | changes the inventory while your script runs: a third place for a weapon, no settings page. Without it the inventory is the game's own. `me.inventory()` gives it back |
| `me.highlight{ 2, 5 }` | a coloured line around these players, only where they can be seen. Call it again when the list changes, `me.highlight()` ends it. Each player picks the colour under F10 > Settings > Server settings, which shows it while a script uses this. Needs 2.45.0 |
| `me.map_title("The Arena")` | the big name in the middle when a map loads. `""` shows nothing at all, without the bars too. Set it once, or for each map in `on("level")`: the game shows it three seconds after a map begins. `me.map_title()` gives the game's own back from the next map on. Needs 2.47.0 |
| `me.zoom(2.5)` `me.kick(up, right)` `me.swing()` `me.axes()` | closer, recoil, swinging arms for the others, and the directions ahead, right, up |
| `world.shot(id, at)` | that player's arms jump, and you get the place where their barrel ends. `at` is what they hit: their gun points there |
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
| `LIGHT` or `LIGHT #FF8040` | a light; its scale is how far it reaches |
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
Settings > Camera has the field of view of what you hold. It doesn't change the world's.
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

## Voice chat

Everybody on a server can talk. F10 > Settings > Server settings has the microphone, the key (B at first) and how it works: hold the key, press it
on and off, or always open. The symbol next to a name, over the head and on the scoreboard: a microphone with waves is speaking, one without can
speak, a crossed one has none or keeps it off, a red one is muted by you (F10 > Players).

Who hears whom is the server's choice, in its `server.json` or under F5 > Settings:

| `"voice"` | |
|---|---|
| `"all"` | everybody hears everybody, on every map |
| `"near"` | only who's on the same map and closer than `"voice_range"` metres, out of the mouth of whoever speaks |
| `"off"` | nobody |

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
