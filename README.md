# Multicid

Multicid (LunacidMultiClient until 1.0.22) is a multiplayer client for [Lunacid](https://store.steampowered.com/app/1745510/Lunacid/), built on BepInEx. It turns the game into something like MTA:SA or FiveM: you start it, pick a server from a list and join, and the server decides what is played there. That can be the story together with friends, or a server with its own rules, maps, weapons and menus, all written in Lua.

You can also host a server yourself, straight out of the game, and write your own mods in Lua without compiling anything.

**Contents:** [What it does](#what-it-does) · [What you need](#what-you-need) · [Installing](#installing) · [Updating](#updating) · [Joining a server](#joining-a-server) · [Hosting a server](#hosting-a-server) · [Keys](#keys) · [Console](#the-f8-console) · [Settings](#settings) · [Lua mods](#writing-lua-mods) · [Server scripts](#writing-server-scripts) · [Safety and privacy](#safety-and-privacy) · [When something doesn't work](#when-something-doesnt-work) · [Uninstalling](#uninstalling) · [What's in the folders](#whats-in-the-folders) · [Credits](#credits-and-licences)

## What it does

**Playing together**
- A server browser in place of the title menu: public servers, your local network, favourites and recent ones. You can also join by code or address.
- You see the other players walk, fight, cast and get hurt. Enemies, levers and, if the server wants it, loot are shared.
- PvP, if the server switches it on.
- Text chat and voice chat: push to talk, on and off, or always open. You can mute anybody for yourself. The server decides who hears whom, and how far a voice carries.
- Names and health bars above other players get smaller with the distance, and only show while you can see the player.
- Names and chat show every typeable character, emoji too (in one colour). Arabic, Hebrew and Hindi are shown letter by letter, not joined.
- Whatever a server needs (scripts, maps, models, sounds) is downloaded while you join. You don't install anything for a single server.

**Hosting**
- Share one of your saves, start a temporary server for one evening, or keep a server in a folder of its own.
- Friends from outside can usually join without you touching your router: the server opens its port by itself, and where that doesn't work there is a way through Steam.
- You decide whether your server shows up in the public server list. It's off until you switch it on.
- The server is a separate small program. It runs without the game, without Steam and without a graphics card, so it can move to another PC.
- An admin menu in the game, bans, passwords, and characters that live on the server.

**The game itself**
- Everybody has a full body made from their portrait: it walks, runs, jumps, swims, blocks and casts, and it strikes differently with a sword, a spear, a dagger, a claw or a bow. Models a server brings along move the same way. Their hair, skirts, capes, tails and ears swing by themselves when the model has bones for them.
- Two keys for everything, first and third person, crouching, a crosshair editor, field of view and weapon position. If you like, you see your own body when you look down. Left-handed? Settings > Gameplay > Weapon hand mirrors the weapon and both hands, and others see it too.
- Drawing with Direct3D 11, Vulkan, Direct3D 12 or OpenGL. Window modes, frame limit, optional ray traced reflections.
- Your Discord profile can show what you play: the story or a server, the map, and how many players are there. One switch turns it off.
- "Play the story" still opens the normal single player game with your normal saves.
- Pictures of your own as your character (`LUNACID_Data/EX1_IMG.png` to `EX3_IMG.png`) can have any size from 180 x 200 pixels up. The middle is shown, in the shape 9:10.
- A profile picture of its own, separate from your character: your Steam picture by itself, or any PNG or JPG you add.

**Modding**
- Pictures and .glb models of mods and servers are shown in full quality, up to 16384 pixels across.
- Lua mods in plain text files. Turn each one off, on or start it again while the game runs. What's off stays off.
- Server scripts in the same language, with a part for the server and a part for the players.

## What you need

- Lunacid on Steam, on Windows 10 or 11, 64 bit. **The game is not part of this download.**
- Everybody who plays together needs a client that speaks the same version of the network protocol. The easy way is that everybody uses the newest one. A server that doesn't match says "other version" in the list.
- If you already use BepInEx 5 with other mods: this comes with BepInEx 5.4 and its files replace yours in `BepInEx/core`. Your other plugins stay where they are. Whether they get along with this client is not tested.

## Installing

1. Close the game.
2. On this page click the green **Code** button, then **Download ZIP**.
3. Find your Lunacid folder: in Steam, right click Lunacid > **Manage** > **Browse local files**. It's the folder with `LUNACID.exe` in it.
4. Open the ZIP. There is **one folder inside, `Multicid-main`. Open that one too.**
5. Select everything in it (`BepInEx`, `winhttp.dll`, `doorstop_config.ini`, `.doorstop_version`, `steam_appid.txt`) and drag it into the Lunacid folder, next to `LUNACID.exe`. If Windows asks, let it replace the files.
6. Start the game. The first start takes longer than usual. The client's menu comes after the game's own KIRA logo.

It should look like this:

```
Lunacid/
├─ LUNACID.exe            the game
├─ LUNACID_Data/          the game
├─ BepInEx/               from the ZIP
├─ winhttp.dll            from the ZIP
├─ doorstop_config.ini    from the ZIP
└─ steam_appid.txt        from the ZIP
```

You know it worked when the game shows the client's own menu with **Servers**, **Host a server** and **Settings**, and the window title says "Multicid" with the version. While you play it also says where: "Playing on" and the server's name, or "Singleplayer".

> If you see the normal title menu, the files are most likely one folder too deep. `winhttp.dll` has to lie directly beside `LUNACID.exe`.

## Updating

From version 2.39.0 on the client does this itself:

1. In the main menu it compares its version with this repository, once at the start and then once an hour.
2. If there is a newer one, a window tells you its number and asks if you want to install it now. After **Not now** a green bar stays on every page of the client's menu, also in F10 while you play, and **Yes** there does the same. While you play it warns you first: you get disconnected from the server, or should save. Nothing is downloaded before you say yes. (Before 1.0.22 there was only the bar in the main menu, and **Not now** hid it until the next start.) (Version 2.39.0 has one button instead, **Update and restart**.)
3. It downloads only the files that changed and checks each one against its SHA-256 in [`BepInEx/client-files.json`](BepInEx/client-files.json).
4. The game closes, the files are swapped, and the game starts again. This takes a few seconds.

If a file can't be replaced, the old files are put back and the menu tells you. The replaced files stay in `BepInEx/update/old` until the next update.

**What stays yours:** your settings in `BepInEx/config`, your saves, your servers, and other mods are never touched. A client file you changed yourself also stays, as long as the new version didn't change the same file.

**1.0.0 is newer than every 2.x:** the numbers started again with release 1. A client from before calls that update by its inner number, something like v2.52.0, and shows 1.0.0 once it's installed.

**From 2.40.0 or older to 2.41.0 or newer:** `LunacidTogether` and the Lua of the client are now inside `LunacidClient.dll`. At the first start the client moves the old folders `BepInEx/plugins/LunacidTogether` and `BepInEx/plugins/LunacidClient/lua` to `BepInEx/update/before 2.41.0`. Nothing in them is used any more. If you had changed something in there, it's still in that place, but it doesn't count now.

**By hand:** the same steps as [Installing](#installing), over the old files. That also repairs a client that is missing something, and it is how you get from an older version to the first one with the updater.

## Joining a server

1. In the main menu open **Settings > Account** and choose a name.
2. Open **Servers** and pick one from **Public**, **Local network**, **Favorites** or **Recent**. If a friend gave you a code (`XXXX-XXXX-XXXX`, or `S-XXXX-XXXX-XXXX` for one through Steam) or an address, type it into the field at the bottom and click **Connect**.
3. On the right, choose which of your saves to bring along. You bring that character's things. Some servers keep a character of their own for you instead.
4. Click **Join**. The server's files are downloaded, then the level loads. A full screen loading page stays until everything the server runs is ready and its keys count, so nothing is half there when you come in. If a script is broken or a server doesn't answer, you get in anyway after a while and are told what's missing.

Your save is not changed by playing on a server unless you switch on **Save into this slot**.

To leave: **F10 > Disconnect**, or type `dc` in the F8 console.

If you get disconnected, kicked or banned, or can't get in, a window over the main menu says so and gives the reason.

## Hosting a server

Open **Host a server** in the main menu. There are three ways:

| | What it is |
|---|---|
| **Share a save** | Friends come into the world of one of your saves, at the place where you saved it, each with a character of their own. A copy of the save is kept first. |
| **Temporary server** | For one evening. What people did there is gone afterwards, the settings on the page stay. |
| **Saved servers** | A folder beside `LUNACID.exe` with its own settings, scripts and players. **Save a basic server** makes a new one with the newest server program. |

Set the name, password and number of players (without a name it's called after you, like "Ann's server"), click **Start and join**, and send your friends the code from **How people join**.

### Letting friends in from outside

Nobody has to go into the router's settings if one of the first two works. Windows Firewall has to let the server through: say yes if it asks.

- **Internet:** the server asks your router to open its port (UDP 27777) and takes that back when it stops. The page says whether it worked. This is the direct way, with the least delay. It can't work when the router has UPnP switched off, or when your provider shares one internet address between several customers. If your router can't do it, you can still forward the port by hand.
- **Steam:** for when the port can't be opened. The code starts with **S**. Steam connects the two PCs directly if it can, and over Valve's servers if not. You and your friends need Steam running before the game starts, with an account that owns Lunacid, and with the same rights as the game: both as administrator, or neither. Everybody needs build 2.54.0 of the client or newer. It only works for servers started from the game.
- **Same network:** your server shows up under **Local network** by itself.
- **VPN** (Radmin, Hamachi, ZeroTier, Tailscale): choose the tab **VPN** for the right code.

The server's own window lists these codes too (since 1.0.20), with what each one is for. Type `code` in it to see them again.

Don't want anybody from the internet? Switch off **Let people in from the internet** before you start the server.

A normal code is your IP address and port written differently, and it can be turned back into them. A code with **S** is your Steam account written differently, and while you play together the two PCs can still see each other's address. Give codes only to people who may know that.

### The public server list

**Show it in the public server list** is off at first. Switched on, everybody with the client finds your server under **Servers > Public** and can join, unless it has a password. You can change it while the server runs. It disappears when the server stops.

- The list works through Steam: you and the people looking at it need Steam running before the game starts. It needs nothing from your router.
- It shows the server's name, description and number of players. Your internet address isn't on it, but your Steam account can be found out, and while somebody plays with you the two PCs can see each other's address.
- A server started with `start-server.cmd` can't be on it.

### Running it on another PC

Copy the folder of a saved server there and start `start-server.cmd`. To make yourself an admin, type `serial` in your F8 console, right click the line to copy it, and type this in the server's window:

```
admin add YOUR-SERIAL
```

After that, **F5** in the game opens the admin menu. `help` in the server's window lists every command, `restart` closes the server and opens it again. You type in the line at the bottom that starts with `>`.

Servers started from the game always use the newest server program. `start-server.cmd` takes it from `BepInEx/server-program` by itself while the server's folder is beside `LUNACID.exe`. A server saved before 1.0.10 needs the new `start-server.cmd` from there once. On another PC, copy the `.exe`, `.dll` and `.config` files over after a client update.

**On Linux** (64-bit PC, since 1.0.30): pick the server under **Host a server > Saved servers** and click **Get the Linux server**. It downloads the program (28 MB) from this repository into the server's folder. Copy that folder to the Linux PC and run `sh start-server.sh` in it. .NET doesn't have to be installed. It was tried on Ubuntu. After a client update, click the button again and copy the file `LunacidServer` over.

### `server.json`

Every server has one. Most of it can be set in the menu.

| Key | Meaning |
|---|---|
| `name`, `description`, `password`, `port`, `players` | what they say |
| `open_port` | `true`: opens the port in the router by itself, and lets people in through Steam if the game started the server |
| `public` | `true`: shows up in the public server list while it runs from the game's menu |
| `spawn` | where everybody starts, for example `{ "level": "HUB_01" }` |
| `characters` | `"own"`: people bring a save. `"server"`: characters live on the server |
| `pvp`, `loot` | hurting each other, shared pickups |
| `roam`, `warp` | may people leave the level, may they jump to each other |
| `voice`, `voice_range` | `"all"`, `"near"` (with a distance in metres) or `"off"`. A script can decide it for each two players |
| `scripts` | the script folders that start with the server |

## Keys

These are the keys at the start. You can change most of them under **Settings > Keys**, and give everything a second key.

| Key | |
|---|---|
| **F10** | the main menu, anywhere |
| **F8** | the console, anywhere |
| **Esc** | opens the menu too, or goes back |
| **T** | chat, also in a game of your own |
| **/** | chat with the `/` already typed, for commands |
| **B** | voice chat |
| **X** | first person, over the left or right shoulder. Hold it to look around yourself |
| **1**, **2** | weapon slots, and **3** on servers that have a third one |
| **Mouse wheel** | next weapon (down), the one before (up). It can go on any key except Attack and Block |
| **Q**, **F** | next quick item, use it |
| **C**, **V** | left and right ring |
| **Ctrl**, **Shift** | crouch, sprint on and off |
| **R**, **Z** | reload, inspect the weapon |
| **Tab**, **I** | inventory. On servers with a scoreboard Tab shows that instead |
| **F1** | Lua mods: turn them on and off, restart, reload all of them (it warns you first), and a log of what they say, to mark and copy (Ctrl+C, or a right click for a whole line) |
| **F5**, **F7** | admin menu and PvP menu, on servers that have them |

Servers can add keys of their own. They are listed under **Settings > Server settings** while you are there.

## The F8 console

| Command | |
|---|---|
| `help` | lists the commands |
| `connect ADDRESS [password]` | join by address or code |
| `disconnect` or `dc` | leave the server |
| `reconnect` | the last server again |
| `name NEW NAME` | change your name |
| `players` | who is here |
| `say TEXT` | write into the chat |
| `serial` | your serial. Only you see it, and only here |
| `bind KEY ACTION` | one more key for something: `bind mouse4 +jump` |
| `bind KEY COMMAND` | a key for a line of the console: `bind k say hello`. Several with `;` between them |
| `bind KEY`, `unbind KEY` | shows what is on a key, takes it off |
| `binds`, `unbindall` | lists all of them, takes all of them off |
| `actions` | everything a key can do |
| `clear`, `quit` | empty the console, close the game |

Anything else goes to the server as a command: `heal` is the same as `/heal` in the chat.

**Keys from the console** come on top of the ones in the settings, as many as you like. What a server put on a key of its own is in `actions` too while you are there: `bind n +shop`. That one only counts on servers that have it, anywhere else the key does what it did before. Keys are called `a`, `space`, `f3`, `leftshift`, `kp_5`, `mouse4`, `mwheelup`, `mwheeldown` and so on. Attack and Block can't be on the wheel.

The chat (**T**) also opens in single player. Nobody else reads it there, and it knows three commands of its own: `/help`, `/clear` and `/noclip`.

## Settings

**F10 > Settings** has these pages: Account, General, Gameplay, Video, Audio, Crosshair, Keys, Camera, Voice chat, and Server settings while you are on a server.

- **Search settings** at the top finds a setting on any page, Server settings too, and you can change it right there. Other words for the same thing work as well: "refresh rate" finds the frame limit, "mouse speed" the sensitivity. Escape or **Clear** brings the pages back.
- **Discord Rich Presence** (Account): shows on your Discord profile that you play Lunacid, where, and for how long. It is on at first. Discord has to run on the same PC, before or after the game.
- **Profile picture** (Account): your Steam picture when Steam runs, until you pick another. **Add a picture** takes a PNG or JPG of any size from your PC, the middle of it is shown. The `EX1_IMG.png` pictures in `LUNACID_Data` are in the list too, and so is everything you put into `BepInEx/pictures`. Without Steam and without a picked one it is a question mark. Picking a character does not change it.
- **Drawing API** (Video > Rendering): Direct3D 11 is what the game was made for. Vulkan, Direct3D 12 and OpenGL can be faster or slower depending on your PC, so try them. A change counts from the next start, and if the game doesn't come up with it, the start after that goes back to Direct3D 11. Vulkan downloads [DXVK](https://github.com/doitsujin/dxvk) once.
- **Anisotropic filtering** (Video > Rendering): off, 2x, 4x, 8x or 16x. Keeps floors and walls clear that you see at a flat angle.
- **Pictures of models** (Video > Rendering): whether the pictures on models of mods and servers stay untouched (**Full quality**), get packed to save memory, or **Automatic**: untouched until they fill a quarter of your graphics card's memory.
- **Frame limit** (Video > Screen): a list you can search. For a number that is not in it, type it, or pick **Custom value…**: anything from 10 to 1000. This is how many pictures the game draws in a second, it does not change your monitor.
- **Resolution** (Video > Screen): a list you can search. The first start takes your screen's own resolution.
- **Window mode and resolution** change when you click **Apply**, and go back by themselves after 15 seconds if you don't confirm.
- **See your body** (Camera): in first person you see your feet and body when you look down. It is off at first.
- **Menu sounds** (Audio): how loud the sounds of the client's own menus are. All the way down is silent.
- **Enemy highlight** (Server settings): the color of the outline around enemies: red, cyan, yellow or purple. Only on servers that use it, and never through walls.
- **Crosshair codes** (Crosshair > Code): **Copy code** puts your crosshair into a short text you can send to somebody. Paste one you got and press **Use code**. The button that shows up then brings your old crosshair back.
- **Stretch with the resolution** (Crosshair): when the picture is stretched (**Stretched** in Video), the crosshair is pulled wide with it. Switch this off and it keeps its shape. It is on at first.
- **Voice chat**: your microphone, how you talk (push to talk, on and off, always open), how loud it is, and a test to hear yourself, also in the main menu. Whether a server has voice chat at all is up to the server.
- **Pause singleplayer in the background** (General): the game keeps running while you are in another window. Switch this on and the story stops until you come back. Menus, loading and servers never stop. It is off at first.
- **Memory** (General): is tidied by itself whenever a level loads, and while you're in another window. The button does it right away.
- **Sliders:** hold Shift while dragging for finer steps. The round arrow puts the normal value back.

Settings are kept in `BepInEx/config`, in the files called `lunacid.*`. Deleting one puts that part back to how it was at the start. Leave `lunacid.identity` alone: it is what servers recognise you by.

## Writing Lua mods

A mod is a folder in `BepInEx/plugins` with two text files.

`BepInEx/plugins/MyMod/mod.json`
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

`BepInEx/plugins/MyMod/main.lua`
```lua
print("Hello from " .. mod.name)

events.on("playerJump", function(player)
  player.jumpHeight = 6          -- moon boots
end)
```

Start the game and press **F1**. Your mod is in the list. Change the file, press **Restart** beside it, and the change is there without a restart.

Mods can hook any function of the game, add items and weapons, load models, maps and sounds, and draw menus. This comes with the client:

| In `BepInEx/plugins/LunacidLua/docs` | |
|---|---|
| `Guide.html` | the whole guide: every event, hook and function with an example, mods, menus, maps, server scripts. Here on GitHub it is [Lua Guide.md](Lua%20Guide.md) |
| `Game classes.html` | every class of the game, with a search box |
| `autocomplete/` | completion for Visual Studio Code |
| `examples/` | four small mods to start from |

## Writing server scripts

A server script is a folder in the server's `scripts` folder, like a resource in MTA or FiveM:

```
scripts/my-thing/
├─ resource.json     name, and which files belong to it
├─ server.lua        runs only on the server, players never get it
├─ client.lua        sent to every player and runs on their PC
└─ files/            pictures, sounds and models that are sent along
```

`resource.json`
```json
{
  "name": "My thing",
  "description": "Shown in the list",
  "server": "server.lua"
}
```

`server.lua`
```lua
server.on("join", function(player)
  server.say(player.name .. " is here")
end)

server.command("gold", function(player, words)
  player:give("gold", tonumber(words[1]) or 10)
end, { help = "how much", admin = true })
```

Switch it on in **Host a server**, in **F5 > Scripts**, or with `start my-thing` in the server's window. `BepInEx/server-program/scripts` has two finished ones to look at: `welcome` and `admin`. Everything a script can do is in `Guide.html`. Everything players download is encrypted, and the files of the `client` list are compiled as well.

## Safety and privacy

- **Scripts from servers are fenced in.** They can't read or write your files or reach the game's own objects, only what the client offers them. Files are checked against their hash before they are used.
- **Everything a server sends is encrypted** (since 1.0.17): models, pictures, sounds, texts and scripts, and scripts are compiled as well. The files stay encrypted in `BepInEx/server-resources`, and only players who join get the keys. That makes copying them hard, not impossible: your PC has to run and show it all, so somebody skilled who changes the client can still get at it. Secrets belong in `server.lua`, which never leaves the server. Server owners: the key is in the server's `data/files.key`, keep it to yourself and take it along when you move the server.
- **Lua mods you install yourself are not.** A mod in `BepInEx/plugins` can do anything a program can. Only install mods from people you trust.
- **Your serial** is how servers recognise you, for bans and saved characters. It is made from your mainboard and system disk, and only hashes leave your PC. It is shown in one place, your own F8 console.
- **The client doesn't stop cheaters.** It runs on the player's PC, so somebody who changes it can cheat. Use a password if you want to play among friends.
- **Discord:** anybody who can see your activity on Discord can read the server's name, the map, the number of players and how long you have been playing. Addresses and join codes are never sent, not even when they are part of a server's name. Switch it off under **Settings > Account**, and nothing is sent.
- **Your profile picture**, also when it is the one from Steam, is sent small (64 x 64) to the server you are on, so the others can see it on the scoreboard. Pick another under Settings > Account if you do not want your Steam picture there.
- **What it connects to:** the servers you join and those in the lists you look at, and GitHub for updates, the public server list and, if you choose Vulkan, DXVK. A public STUN server (Google or Cloudflare) tells the client its own internet address for the code. While you host, the server talks to your router, and the way through Steam uses Steam. For Rich Presence it talks to the Discord app on your PC.

## When something doesn't work

The first place to look is `BepInEx/LogOutput.log`. It is written anew at every start.

| Problem | What to try |
|---|---|
| The normal title menu shows up | `winhttp.dll` and `BepInEx` have to lie directly beside `LUNACID.exe`. Some virus scanners remove `winhttp.dll`: check their quarantine. |
| "The server program isn't here" | `BepInEx/server-program` is missing. Install again over the old files. |
| A server says "other version" | One of you has an older client. Update both. |
| Friends can't join from outside | Look at **Host a server > Internet**: it says whether the router opened the port. If not, give them the code under **Steam**. If it did, the firewall may block the server. |
| "Steam is running but didn't accept the game" | The account has to own Lunacid, and Steam and the game need the same rights: both as administrator, or neither. Then start the game again. |
| Banned somebody by address and nobody gets in | People who come through Steam all have the address 127.0.0.1 on the server. `unban 127.0.0.1`, and ban by name or serial instead. |
| A server is "offline", but it is running | The same as above, or its address changed. |
| The game crashes or stays black after changing the drawing API | Start it again, it goes back to Direct3D 11. Or delete `BepInEx/config/lunacid.vulkan.txt`. |
| The update says GitHub still hands out an older file | GitHub needs a few minutes after a new version. Try again in five. |
| The update couldn't replace a file | Close everything that uses the game folder and try again, or install by hand. |
| Something is strange after a server's update | Delete `BepInEx/server-resources` with the game closed. It is downloaded again. |

If you report a problem under [Issues](https://github.com/fekavadasz/Multicid/issues), say which version you have (it's in the window title) and what you did. Look through `LogOutput.log` before you attach it, it can contain addresses of servers and folder names of your PC.

## Uninstalling

- **Only for now:** open `doorstop_config.ini` and change `enabled = true` to `enabled = false`. The game starts as it came from Steam.
- **For good:** delete `winhttp.dll`, `doorstop_config.ini`, `.doorstop_version`, `steam_appid.txt` and the folder `BepInEx`. This also removes your settings, other BepInEx mods, and the copies of shared saves in `BepInEx/hosting`. The game's own saves are not in there. The client also added one line to `LUNACID_Data/boot.config` and kept the original beside it as `boot.config.original`. Steam's **Verify integrity of game files** puts everything of the game back.

## What's in the folders

| Path | |
|---|---|
| `winhttp.dll`, `doorstop_config.ini`, `.doorstop_version` | Unity Doorstop, starts BepInEx with the game |
| `steam_appid.txt` | tells Steam which game this is when it starts from its folder |
| `BepInEx/core` | BepInEx, the mod loader |
| `BepInEx/patchers` | chooses the drawing API before the engine starts |
| `BepInEx/plugins/LunacidLua` | the core: Lua, menus, network, models, sound, voice |
| `BepInEx/plugins/LunacidClient` | one file, `LunacidClient.dll`: the main menu, server browser, hosting, console, keys, crosshair, updates and playing together, with its Lua inside. An `icon.ico` you put next to it becomes the picture in the taskbar |
| `BepInEx/server-program` | the server and a basic server's scripts |
| `BepInEx/opengl` | the files for drawing with OpenGL |
| `BepInEx/client-files.json` | the version and the checksum of every file, for the updater |

Made while you play, and not in this repository: `BepInEx/config` (your settings), `BepInEx/server-resources` (what servers sent), `BepInEx/hosting` (servers started from the game), `BepInEx/update` (the last update).

## Credits and licences

Lunacid is made by KIRA LLC. Multicid is an unofficial fan project and is not affiliated with Kira LLC. Nothing of the game's own files is in here.

It is built on the work of others:

| | |
|---|---|
| [BepInEx](https://github.com/BepInEx/BepInEx) 5 and [Unity Doorstop](https://github.com/NeighTools/UnityDoorstop) | LGPL 2.1 |
| [HarmonyX](https://github.com/BepInEx/HarmonyX), [MonoMod](https://github.com/MonoMod/MonoMod), [Mono.Cecil](https://github.com/jbevain/cecil) | MIT |
| [MoonSharp](https://www.moonsharp.org), the Lua inside | BSD 3-Clause |
| [LiteNetLib](https://github.com/RevenantX/LiteNetLib), the network | MIT |
| [Mono.Nat](https://github.com/mono/Mono.Nat), opening the port in the router | MIT, see `BepInEx/server-program/Mono.Nat-LICENSE.txt` |
| [Concentus](https://github.com/lostromb/concentus), Opus for the voice chat | BSD 3-Clause, see `docs/Concentus-LICENSE.txt` |
| [NVorbis](https://github.com/NVorbis/NVorbis), .ogg sounds of servers | Ms-PL, see `docs/THIRD-PARTY.txt` |
| [NLayer](https://github.com/naudio/NLayer), .mp3 sounds of servers | MIT |
| [WineD3D](https://www.winehq.org), Direct3D through OpenGL, slightly changed | LGPL 2.1, see `BepInEx/opengl` |
| Pirata One, Alegreya, Alegreya SC, [GNU Unifont](https://unifoundry.com/unifont/) (the last inside `Everything.ttf`, changed) | SIL Open Font License 1.1 |

The licence texts are in `BepInEx/plugins/LunacidLua/docs`, `BepInEx/plugins/LunacidLua/lua/fonts/LICENSES.txt` and `BepInEx/opengl`.
