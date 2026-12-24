--[[ Fullscreen-exclusive, windowed fullscreen, borderless window or window, together with the resolution. Picking changes nothing yet: Apply does, and then
     a window asks whether it stays. No answer for 15 seconds, or closing that window, and everything goes back: maybe nobody can see it.
     src/WindowMode.cs does the switching. The game itself only remembers full screen or not (SETTING_FULL), which of the kinds it is stays here. ]]
local M = {}
local kept = config({ mode = 0 }, "lunacid.window")                                -- 0: never picked, it's what the game makes of it
core.window_mode(kept.mode, true)
local NAMES = { "Fullscreen-exclusive", "Windowed fullscreen", "Borderless window", "Window" }
local SAYS = {
  "The game has the screen for itself, for the best frame rate. Alt+Tab puts the game down to the taskbar.",
  "Looks the same, but it's a window: Alt+Tab is quick and other windows can show above it.",
  "As big as the resolution, without a frame, in the middle of the screen.",
  "With a frame and a title, you can move it around.",
}
local WAIT = 15
local hint, hint_until = nil, 0                                                    -- the engine takes a moment to switch
local test                                                                         -- what's being tried: { before, after, keep, over, till }

--- What it is right now.
function M.now()
  if hint and Time.unscaledTime < hint_until then return hint end
  local _, now = core.window_mode()
  return now
end
function M.busy() return test ~= nil end

--- The line in the settings. Gives back what's picked.
function M.choice(g, picked)
  local _, now, problem, alone, state, later = core.window_mode()
  local pick
  if alone then pick = g:choice("Window mode", NAMES, picked)
  else pick = 1 + g:choice("Window mode", { NAMES[2], NAMES[3], NAMES[4] }, math.max(1, picked - 1)) end      -- not offered where it wouldn't be true
  g:note(SAYS[pick] .. (alone and "" or " Fullscreen-exclusive needs Stretched off."))
  if state and pick == 1 and now == 1 then g:note(state) end
  if later and pick == 1 and kept.mode == 1 and not test and g:button("Restart the game now") then core.gfx():Restart() end
  if problem then g:text(problem, { size = 14, color = "bad" }) end
  return pick
end

local function switch(s) hint, hint_until = s.mode, Time.unscaledTime + 2 core.window_mode(s.mode, s.w, s.h) end
local window
local function done(stays)
  local t = test
  if not t then return end
  test = nil
  if stays then kept.mode = t.after.mode core.window_mode(kept.mode, true) t.keep(t.after) else switch(t.before) end
  window:close()
  t.over(stays)
end
window = ui.window{ id = "window_mode", title = "Keep this?", width = 440, side = "center", toggled = function(on) if not on then done(false) end end, draw = function(g)
  if not test then return end
  g:text(NAMES[test.after.mode] .. ", " .. test.after.w .. " x " .. test.after.h)
  g:text(string.format("Goes back by itself in %d seconds.", math.max(0, math.ceil(test.till - Time.unscaledTime))), { size = 14, color = "dim" })
  g:space(6)
  g:row({ 1, 1 }, function(g) if g:button("Keep it", { style = "primary" }) then done(true) end end, function(g) if g:button("Go back") then done(false) end end)
end }
events.on("update", function() if test and Time.unscaledTime >= test.till then done(false) end end)
core.undo(function() if test then local b = test.before test = nil core.window_mode(b.mode, b.w, b.h) end end)

--- Tries { mode, w, h }. keep(after) writes it down, over(stays) runs at the end either way.
function M.try(after, keep, over)
  if test then return end
  test = { before = { mode = M.now(), w = Screen.width, h = Screen.height }, after = after, keep = keep, over = over, till = Time.unscaledTime + WAIT }
  switch(after)
  if not window.Open then window:toggle() end
end
return M
