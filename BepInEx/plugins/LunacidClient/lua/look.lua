-- Looking around. The game reads the mouse 50 times a second and lets the view drag behind it, and it stops at 80 degrees.
-- With this it's read for every picture, the view is where the mouse says, and you can look straight up and down. See Steer.cs.
local steer = core.steer()
local aim = config({ scoped = 1 }, "lunacid.aim")                       -- how fast the view turns while you look through a scope or down the sights, against without
steer.On = true
events.on("update", function()
  local want = not picture_shape or picture_shape.mouse ~= false or camera ~= nil and camera.free == true      -- going around yourself needs it
  if steer.On ~= want then steer.On = want end                                     -- Settings > Gameplay
  local raw = not picture_shape or picture_shape.raw ~= false
  if steer.Raw ~= raw then steer.Raw = raw end
  local near = camera and clamp((camera.zoom - 1) * 10, 0, 1) or 0
  local z = 1 / (1 + (aim.scoped - 1) * near)
  if steer.Zoom ~= z then steer.Zoom = z end
end)
core.undo(function() steer.On = false end)
return aim
