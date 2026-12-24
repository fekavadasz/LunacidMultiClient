--[[ What belongs to you and not to any server: the crosshair, the keys and the look at your weapon. Shown in the client's Settings (F10).

     local basics = mods.get("lunacid.basics")
     basics.crouch_held()           is the crouch key down?
     basics.held("Reload")          the same for Reload, Inspect, Crouch, Camera, Voice, Chat and "Weapon 1" to "Weapon 3"
     basics.marker(crit, momentum)  flash the hit marker
     basics.inspect                 a good look at the weapon, see inspect.lua
     basics.camera                  first or third person, see camera.lua. basics.camera.rule("me", { view = "third" })
     basics.server_keys             keys of the server you're on, see server_keys.lua
     basics.screen.sprint           show "Sprint: on" on screen? ]]
old = read_cfg("lunacid.combat.cfg") or {}          -- where these lived in the first version
function me() return game.player() end
function con() return game.control() end

serverkeys = require "server_keys"
binds = require "binds"
crosshair = require "crosshair"
local inspect = require "inspect"
camera = require "camera"
aiming = require "look"
require "slots"
local game_page = require "game_page"
local performance = require "performance"
local screen = config({ sprint = true }, "lunacid.combat.screen")

local STYLES = { "Default", "Cross", "T", "Circle", "Dot" }
local function crosshair_page(g)
  local s = crosshair.settings
  local x, y, w, h = g:place(120)
  g:rect(x, y, w, h, { radius = 4, color = "#3F4533" })
  crosshair.preview(g:screen(x + w / 2, y + h / 2))                                          -- shown for real, over this box
  s.style = STYLES[g:tabs(STYLES, contains(STYLES, s.style) or 1)]
  local lines = s.style == "Cross" or s.style == "T"
  g:scroll(g.page_height and g:page_height() or 440, function(g)
    s.size = g:slider("Size", s.size, 0.3, 3, 0.01, "%", 1)
    if lines or s.style == "Circle" then s.thick = g:slider("Thickness", s.thick, 0.5, 10, 0.01, nil, 2) end
    if lines then s.gap = g:slider("Gap", s.gap, 0, 30, 0.01, nil, 3) end
    s.opacity = g:slider("Opacity", s.opacity, 0.05, 1, 0.01, "%", 1)
    if s.style ~= "Dot" then
      s.dot = g:toggle("Center dot", s.dot)
      if s.dot then s.dot_size = g:slider("Center dot size", s.dot_size, 0.3, 5, 0.01, "%", 1) end
    end
    s.outline = g:toggle("Outline", s.outline)
    if s.outline then
      s.outline_thick = g:slider("Outline thickness", s.outline_thick, 0.5, 6, 0.01, nil, 0.8)
      s.outline_opacity = g:slider("Outline opacity", s.outline_opacity, 0.05, 1, 0.01, "%", 0.5)
    end
    if lines then g:note("Straight lines, gaps and outlines are always whole pixels of your screen, so they stay sharp.") end
    g:title("Color")
    local c = g:colors({ "#ffffff", "#00ff00", "#00ffff", "#ffff00", "#ff8000", "#ff0000", "#ff00ff", "#000000" })
    if c then s.red, s.green, s.blue = c.r, c.g, c.b end
    s.red, s.green, s.blue = g:picker(s.red, s.green, s.blue)
  end, "crosshair")
end

--- A page of the settings: one list, or several behind tabs. Each keeps its place.
local function page(name, parts, tabs)
  local open = 1
  return function(g)
    if tabs then open = g:tabs(tabs, open) end
    g:scroll(g.page_height and g:page_height() or 560, parts[open], name .. open)
  end
end
local general = page("general", { function(g) game_page.general(g) performance.rest(g) g:space(8) game_page.finish(g) end, performance.overlay }, { "General", "Stats overlay" })
local video = page("video", { game_page.video, performance.rendering }, { "Screen and picture", "Rendering" })

local function keys_page(g)
  screen.sprint = g:toggle("Show sprint on screen", screen.sprint)
  binds.page(g)
end

return {
  crosshair = crosshair_page, keys = keys_page, camera_page = camera.page, general = general, gameplay = page("gameplay", { game_page.gameplay }), video = video, audio = page("audio", { game_page.audio }), server_page = serverkeys.page, server_keys = serverkeys, camera = camera, stop = function() binds.stop() end,
  crouch_held = binds.crouch_held, held = binds.held, listening = binds.listening, marker = crosshair.hit, screen = screen, inspect = inspect,
}
