--[[ Seeing yourself: first person, or over your left or right shoulder. One key goes round all three. Yours, on every server and in your
     own game. Hold the key and the mouse goes around you, without turning you. The key is under Settings > Keys, the rest under Settings > Camera. How far away it is comes from the field of view alone.
     A server may decide some of it: camera.rule(who, { view = "third", side = 0.6, height = 0.2 }).

     basics.camera.third     are we looking from outside right now?
     basics.camera.free      is the key held to look around oneself?
     basics.camera.body      is there room to show the body?
     basics.camera.below     looking through the eyes, and the own body should be there when one looks down
     basics.camera.eyes      a script: back into the head for now, there's a scope
     basics.camera.through(point)   where the world has to draw what should sit on the weapon: it has a lens of its own
     basics.camera.zoom      how much closer somebody aims ]]
local camera = { third = false, body = false, below = false, eyes = false, zoom = 1 }
local store = config({ third = false, side = 1, shoulder = 0.5, height = 0.12, lens = 60, legs = false }, "lunacid.camera")
-- Where you hold your weapon, in centimetres: x to the right, y away from you, z up. "reach" is what y was called before 2.16, in metres and with 4 cm as its middle.
store.x, store.z = store.x or 0, store.z or 0
store.turn, store.tilt = store.turn or 0, store.tilt or 0            -- and how it's turned, in degrees: to the right, up
store.y = store.y or store.reach and round((store.reach - 0.04) * 100, 0.01) or 0
local SOLID = -bit32.bor(0xFE, 0x400, 0x800, 0xF000) - 1            -- walls and things, no players, enemies or water
local FAR = 2.4                                                     -- metres, at a field of view of 65
local HANDS = 512                                                   -- the layer of what you hold in first person
local far, side = 0.3, store.side
local view, rest

-- ---- what a server wants. Later ones count more, and what nobody asked for stays yours.
local rules, order, rule = {}, {}, {}
local ALLOWED = { first = { 1 }, left = { 2 }, right = { 3 }, third = { 2, 3 } }
--- who: anything unique. what: { view = "first", "left", "right" or "third", side = 0 to 1.2, height = 0 to 0.8 }, or nil: it's all yours again.
function camera.rule(who, what)
  local i = contains(order, who)
  if i then table.remove(order, i) end
  rules[who] = what
  if what then order[#order + 1] = who end
  rule = {}
  for _, w in ipairs(order) do for k, v in pairs(rules[w]) do rule[k] = v end end
end
function camera.forget() rules, order, rule = {}, {}, {} end
local function allowed() return ALLOWED[rule.view] or { 1, 2, 3 } end
--- 1, 2 or 3: the view you chose, or the nearest one that's allowed here
local function current()
  local mine, a = store.third and (store.side < 0 and 2 or 3) or 1, allowed()
  if contains(a, mine) then return mine end
  if #a == 2 then return store.side < 0 and 2 or 3 end
  return a[1]
end
local function shoulder() return rule.side or store.shoulder end
local function height() return rule.height or store.height end

--- 1: through the eyes, 2: over the left shoulder, 3: over the right one
local function look(n) store.third = n > 1 if n > 1 then store.side = n == 2 and -1 or 1 if not view then side = store.side end end end
-- A short press goes on to the next view, holding it leads the camera around you: from the eyes, too, if one may be outside here
local TAP = 0.25
local since                                                          -- when the key went down
local steer = core.steer()
events.on("update", function()
  local held = binds.held("Camera")
  local c = con()
  if not me() or not c or c.Current_Gameplay_State ~= 0 or ui.typing() then since, camera.free, steer.Free = held and -1 or nil, false, false return end      -- -1: it was for something else
  local tapped = not held and since and since >= 0 and Time.unscaledTime - since < TAP
  if not held then since = nil elseif not since then since = Time.unscaledTime end
  camera.free = held and since >= 0 and not camera.eyes and rule.view ~= "first" and (current() ~= 1 or Time.unscaledTime - since >= TAP)
  if steer.Free ~= camera.free then steer.Free = camera.free end
  if tapped then local a = allowed() look(a[(contains(a, current()) or 0) % #a + 1]) end
end)

--- How far one gets from here before something is in the way.
local function room(from, dir, long)
  local ok, hit = Physics.SphereCast(from, 0.18, dir, long, SOLID, "Ignore")
  return ok and math.max(0, hit.distance) or long
end

local function off()
  if not view then return end
  view:Off() view = nil
  local p = me()
  if p and p.CAM1 and rest then p.CAM1.transform.localRotation = rest end
  camera.third, camera.body, rest, far = false, false, nil, 0.3
end

events.on("lateUpdate", function()
  local p, c = me(), con()
  local cam = p and p.CAM1
  local now = current()
  local around = steer.Around
  if now == 1 and (camera.free or view and around.sqrMagnitude > 0) then now = store.side < 0 and 2 or 3 end
  local outside = now ~= 1 and not camera.eyes
  if cam and c then
    -- what you hold has a lens of its own, and comes closer with the world when you aim
    -- a server's guns are seen through a longer one from further away: flat and compact instead of a stock that fills the corner
    local long = camera.custom == true
    camera.reach = long and 0.2 or 0.04
    local level = clamp(1 - (camera.zoom - 1) * 10, 0, 1)            -- looking down the sights they have to be in the middle, wherever you hold it otherwise
    core.lens():Shift(store.x / 100 * level, store.z / 100 * level, store.y / 100)
    core.lens():Turn(store.turn * level, store.tilt * level, long and 0.6 or 0.45)
    core.lens():Look(cam, HANDS, math.deg(2 * math.atan(math.tan(math.rad(store.lens * (long and 0.75 or 1)) / 2) / math.max(1, camera.zoom))), outside)
  end
  camera.below = store.legs == true and cam ~= nil and c ~= nil and now == 1 and not camera.eyes
  if not cam or not c or not outside then off() return end
  if not view then view, rest = core.view(), cam.transform.localRotation end
  local dt = Time.unscaledDeltaTime
  local turn = p.HEAD.transform.rotation
  local ahead, right, up = turn * Vector3.forward, turn * Vector3.right, turn * Vector3.up
  local eye = cam.transform.position
  local to = around.sqrMagnitude > 0 and Quaternion.Euler(p.ROT.x + around.y, p.ROT.y + around.x, 0) or turn       -- where the picture looks, you go on looking ahead
  side = side + ((now == 2 and -1 or 1) - side) * (1 - math.exp(-14 * dt))

  local top = eye + Vector3.up * room(eye, Vector3.up, height())
  local way = side < 0 and -1 or 1
  local out_ = shoulder() * math.abs(side)
  local function beside(right) return out_ > 0.01 and top + right * (way * room(top, right * way, out_)) or top end
  local over, back = beside(right), to * Vector3.forward * -1
  local from = to == turn and over or beside(to * Vector3.right)
  local want = FAR * (c.CURRENT_SYS_DATA.FOV / 65) / (1 + (math.max(1, camera.zoom) - 1) * 2)
  local free = room(from, back, want)
  if free < far then far = free else far = far + (free - far) * (1 - math.exp(-9 * dt)) end        -- in at once, out gently
  local at = from + back * far

  -- what the crosshair is on, seen from there, is what the eyes look at: swords, spells and bullets all ask them
  local start, reach = over + ahead * 0.25, 500
  local ok, hit = Physics.Raycast(start, ahead, reach, SOLID, "Ignore")
  if ok then reach = hit.distance end
  local ok2, who = Physics.Raycast(start, ahead, reach, 2048, "Collide")
  if ok2 then reach = who.distance end
  local aim = start + ahead * math.max(reach, 1) - eye
  cam.transform.rotation = Quaternion.LookRotation(aim, up)

  camera.third, camera.body = true, far > 0.6
  view:Look(cam, p.CAM2, at, to, HANDS)
end, -50)
events.on("sceneLoaded", function(_, _, additive) if not additive then if view then view:Off() end view, rest, camera.third, camera.body, camera.eyes, camera.zoom = nil, nil, false, false, false, 1 end end)
core.undo(function() steer.Free = false off() core.lens():Off() end)
--- A point of the weapon, where the world has to draw something for it to look like it's right there.
function camera.through(at) return core.lens():Through(at) end

function camera.page(g)
  g:scroll(g.page_height and g:page_height() or 560, function(g)
    local names, a = { "First person", "Third, left", "Third, right" }, allowed()
    local ruled = rule.view ~= nil or rule.side ~= nil or rule.height ~= nil
    if ruled then g:text("This server decides part of it.", { color = "accent" }) end
    if #a == 1 then g:text("View: " .. names[a[1]], { color = "dim" })
    else
      local was = contains(a, current())
      local now = g:choice("View", map(a, function(i) return names[i] end), was)
      if now ~= was then look(a[now]) end
    end
    if rule.side then g:text(string.format("To the side: %.2f", rule.side), { color = "dim" }) else store.shoulder = g:slider("To the side", store.shoulder, 0, 1.2, 0.05, nil, 0.5) end
    if rule.height then g:text(string.format("Height: %.2f", rule.height), { color = "dim" }) else store.height = g:slider("Height", store.height, 0, 0.8, 0.02, nil, 0.12) end
    if contains(a, 1) then store.legs = g:toggle("See your body", store.legs == true, { note = "In first person: look down and your feet, legs and chest are there" }) end
    g:title("What you hold")
    store.lens = g:slider("Field of view", store.lens, 40, 100, 0.01, nil, 60)
    store.x = g:slider("X, left and right", store.x, -15, 15, 0.01, " cm", 0)
    store.y = g:slider("Y, near and far", store.y, -15, 30, 0.01, " cm", 0)
    store.z = g:slider("Z, down and up", store.z, -15, 15, 0.01, " cm", 0)
    store.turn = g:slider("Rotation, horizontal", store.turn, -45, 45, 0.01, "°", 0)
    store.tilt = g:slider("Rotation, vertical", store.tilt, -45, 45, 0.01, "°", 0)
    g:note("For every weapon. A larger field of view: a smaller weapon, more of the arm. None of this changes what you see of the world. While you drag, the menu turns see-through.")
    if g:button("Weapon back to normal") then store.lens, store.x, store.y, store.z, store.turn, store.tilt = 60, 0, 0, 0, 0, 0 end
    g:title("The rest")
    g:note("How far back the camera is comes from the field of view, under Video.")
    if g:button("Camera back to normal") then store.shoulder, store.height = 0.5, 0.12 end
  end, "camera")
end
return camera
