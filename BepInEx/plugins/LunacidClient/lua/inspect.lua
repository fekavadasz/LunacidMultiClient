--[[ A good look at what you hold, like in Valorant. It's yours, not the server's: the key is under Settings > Keys, and it works
     with every weapon, in your own game and on every server. Fighting ends it. Hold the key and its last part goes on until you let go.

     A server's weapon only says how it wants to be shown: content.weapon("CLAW", { ..., inspect = "karambit" })
       karambit   spins around the finger    (turns the piece MODEL)
       butterfly  flips open and shut        (turns the pieces BLADE and HANDLE)
       gun        shows one side, then the other
       sword      the same with a wider turn, for long things
       { seconds = 4 }   the script has a move of its own for it: the key and when it ends stay ours, me.inspecting() tells it where we are
                         hold = { 2, 3 }: while the key is held it goes round from second 2 to 3. With rock = true slowly back and forth
     Nothing said: a karambit or butterfly by its name, guns and bows as a gun, everything else as a sword.

     basics.inspect.now()          place, degrees and pieces of this moment, or nil
     basics.inspect.busy(on)       a script: not now, my weapon is doing something
     basics.inspect.taken          Lunacid Together says here which weapons it poses itself ]]
local inspect = { taken = function() return false end }

-- { seconds, right, up, ahead, tilt, turn, roll }, on top of how the weapon sits
local STYLES = {
  gun = { hold = { 1.95, 2.95, rock = true }, clicks = { 0.4, 1.85 }, sound = "cloth", move = {
    { 0, 0, 0, 0, 0, 0, 0 }, { 0.45, -0.05, 0.05, -0.02, -14, -48, 16 }, { 1.35, -0.052, 0.056, -0.02, -17, -53, 20 }, { 1.95, -0.06, 0.06, 0.03, -6, 38, -34 },
    { 2.95, -0.062, 0.066, 0.03, -9, 44, -40 }, { 3.5, 0, 0, 0, 0, 0, 0 } } },
  sword = { hold = { 2, 2.95, rock = true }, clicks = { 0.4 }, sound = "cloth", move = {
    { 0, 0, 0, 0, 0, 0, 0 }, { 0.5, -0.1, 0.06, 0.05, 6, -34, 24 }, { 1.4, -0.105, 0.068, 0.05, 8, -40, 30 }, { 2, -0.12, 0.06, 0.08, 4, 52, -20 },
    { 2.95, -0.125, 0.068, 0.08, 6, 60, -26 }, { 3.5, 0, 0, 0, 0, 0, 0 } } },
  karambit = { hold = { 2.7, 3 }, clicks = { 0.35, 0.62, 0.9, 2.4, 2.7, 3.0 }, sound = "flick", move = {
    { 0, 0, 0, 0, 0, 0, 0 }, { 0.3, -0.05, 0.045, 0.02, 10, -22, -6 }, { 1.2, -0.055, 0.05, 0.02, 12, -26, -8 }, { 1.65, -0.07, 0.17, 0, 26, -52, -22 }, { 2.25, -0.075, 0.178, 0, 30, -58, -28 },
    { 2.6, -0.05, 0.05, 0.02, 8, -20, -6 }, { 3.35, -0.05, 0.05, 0.02, 8, -20, -6 }, { 3.8, 0, 0, 0, 0, 0, 0 } },
    -- pieces: { seconds, degrees }
    pieces = { MODEL = { { 0.3, 0 }, { 0.62, 360 }, { 0.9, 720 }, { 1.22, 1080 }, { 2.35, 1080 }, { 2.7, 720 }, { 3.0, 360 }, { 3.35, 0 } } } },
  butterfly = { hold = { 2.25, 3.2 }, clicks = { 0.3, 0.66, 1.0, 1.35, 2.5, 2.84, 3.1 }, sound = "flick", move = {
    { 0, 0, 0, 0, 0, 0, 0 }, { 0.3, -0.05, 0.05, 0, -16, 20, -14 }, { 0.6, -0.055, 0.045, 0, -4, 6, 14 }, { 1.0, -0.06, 0.055, 0, -14, 24, -10 }, { 1.4, -0.06, 0.06, 0.01, -12, -42, 30 },
    { 2.25, -0.065, 0.068, 0.01, -15, -50, 38 }, { 2.6, -0.05, 0.05, 0, -14, 14, -8 }, { 2.9, -0.04, 0.045, 0, -4, 8, 8 }, { 3.2, -0.065, 0.068, 0.01, -15, -50, 38 }, { 3.7, 0, 0, 0, 0, 0, 0 } },
    -- how far the blade is folded over the handle, and the loose handle over the blade
    pieces = { BLADE = { { 0.15, 0 }, { 0.32, -180 }, { 0.5, -180 }, { 0.68, 0 }, { 1.0, 0 }, { 1.35, -360 }, { 2.35, -360 }, { 2.52, -540 }, { 2.66, -540 }, { 2.84, -720 } },
      HANDLE = { { 0.12, 0 }, { 0.36, -180 }, { 0.5, -180 }, { 0.72, 0 }, { 0.98, 360 }, { 1.4, 360 }, { 2.3, 360 }, { 2.55, 180 }, { 2.66, 180 }, { 2.9, 360 }, { 3.15, 720 } } } },
}
local SOUNDS = { cloth = assets.sound("sounds/cloth.wav"), flick = assets.sound("sounds/flick.wav") }

--- Glides from one line of a list to the next. Returns a plain list of the numbers after the time.
local function along(list, t)
  local a, r = list[1], {}
  local b, k = a, 0
  for i = 2, #list do b = list[i] if t < b[1] then k = clamp((t - a[1]) / (b[1] - a[1]), 0, 1) k = k * k * (3 - 2 * k) break end a, k = b, 0 end
  for n = 2, #a do r[n - 1] = a[n] + (b[n] - a[n]) * k end
  return r
end

local looking                                    -- { id, since, style, click, root, at, turn, pieces }
local busy_until = -1

local function name_of(w) return game.bare((w.name:gsub("%(Clone%)", ""))) end
local function style_of(w)
  local name = name_of(w)
  local e = content.find("weapon", name)
  if e and type(e.inspect) == "table" then return { move = { { 0, 0, 0, 0, 0, 0, 0 }, { clamp(tonumber(e.inspect.seconds) or 3, 0.2, 30), 0, 0, 0, 0, 0, 0 } }, clicks = {}, hold = e.inspect.hold, own = true } end
  if e and STYLES[e.inspect] then return STYLES[e.inspect] end
  if name:find("KARAMBIT") then return STYLES.karambit elseif name:find("BUTTERFLY") then return STYLES.butterfly end
  return (w.type == 1 or e and (e.hold == "rifle" or e.hold == "pistol")) and STYLES.gun or STYLES.sword
end

--- The weapon in the hand, if nothing is going on with it.
local function calm()
  local p, c = me(), con()
  local w = c and c.EQ_WEP
  if not p or not w or not alive(w) or w.menu or c.Current_Gameplay_State ~= 0 or p.Freeze or not p.HANDS.activeInHierarchy then return nil end
  if Time.unscaledTime < busy_until then return nil end
  if not inspect.taken() and (w.wep_state ~= 0 or w.block_state ~= 0 or w.cooling > 0) then return nil end
  return w
end

local function stop()
  local l = looking
  looking = nil
  if not l or not l.root or not alive(l.root) then return end
  l.root.localPosition, l.root.localRotation = l.at, l.turn
  for _, x in ipairs(l.pieces) do if alive(x.t) then x.t.localRotation = x.turn end end
end
inspect.stop = stop

--- Keeps it away for this moment: call it again as long as it's true.
function inspect.busy(on) if on then busy_until = Time.unscaledTime + 0.1 stop() else busy_until = -1 end end

--- For how many seconds, or nil.
function inspect.since() return looking and Time.unscaledTime - looking.since or nil end
function inspect.now()
  if not looking then return nil end
  local t = Time.unscaledTime - looking.since
  local m, pieces = along(looking.style.move, t), {}
  for n, list in pairs(looking.style.pieces or {}) do pieces[n] = along(list, t)[1] end
  return vec(m[1], m[2], m[3]), vec(m[4], m[5], m[6]), pieces
end

local ROCK = 3                                   -- seconds for once back and forth
--- The key is held at the end of the part that goes on: the clock goes back, so whoever asks since() sees it again.
local function hold_on(l, down)
  local h, now = l.style.hold, Time.unscaledTime
  if not h or not (h[1] >= 0 and h[2] >= h[1] + 0.1 and h[2] < l.style.move[#l.style.move][1]) then return end
  if not down then l.let_go = true end
  if l.let_go then return end                                               -- the ending plays, and once it does it isn't held again
  if now - l.since < h[2] and not l.rock then return end
  if h.rock then
    l.rock = l.rock or now
    l.since = now - h[2] + (h[2] - h[1]) * (1 - math.cos((now - l.rock) / ROCK * 2 * math.pi)) / 2
  else
    l.since = now - h[1] - (now - l.since - h[2]) % (h[2] - h[1])
    l.click = 1
    for _, c in ipairs(l.style.clicks) do if c < now - l.since then l.click = l.click + 1 end end
  end
end

local function start_look(w)
  stop()
  looking = { id = w:GetInstanceID(), since = Time.unscaledTime, style = style_of(w), click = 1 }
  if inspect.taken() then return end                                         -- somebody else puts it where it goes
  local t = w.transform
  looking.root, looking.at, looking.turn, looking.pieces = t, t.localPosition, t.localRotation, {}
  for _, x in ipairs(components(w, Transform)) do
    if x.name == "Character1_RightHand" then looking.fist = looking.fist or x end
    if looking.style.pieces and looking.style.pieces[x.name] then table.insert(looking.pieces, { t = x, turn = x.localRotation, name = x.name }) end
  end
end

local was_down = false
events.on("update", function()
  local down = binds.held("Inspect")
  local pressed = down and not was_down
  was_down = down
  if not pressed and not looking then return end
  local w = calm()
  if looking then
    hold_on(looking, down)
    local t = Time.unscaledTime - looking.since
    local l = looking.style.move
    if not w or w:GetInstanceID() ~= looking.id or t > l[#l][1] then stop()
    elseif looking.style.clicks[looking.click] and t >= looking.style.clicks[looking.click] then
      looking.click = looking.click + 1
      assets.play(SOUNDS[looking.style.sound], nil, 0.35).pitch = 0.9 + math.random() * 0.25
    end
  end
  if pressed and w and not looking and not ui.typing() then start_look(w) end
end)

-- after the game's own animation: around the fist, seen from the eyes
events.on("lateUpdate", function()
  local l = looking
  if not l or not l.root then return end
  local p = me()
  if not p or not p.CAM1 or not alive(l.root) then looking = nil return end
  local eye = p.CAM1.transform
  local at, turn, pieces = inspect.now()
  l.root.localPosition, l.root.localRotation = l.at, l.turn
  local pivot = l.fist and l.fist.position or l.root.position
  local q = eye.rotation * Quaternion.Euler(turn) * Quaternion.Inverse(eye.rotation)
  l.root.position = pivot + q * (l.root.position - pivot) + eye:TransformVector(at)
  l.root.rotation = q * l.root.rotation
  for _, x in ipairs(l.pieces) do x.t.localRotation = x.turn * Quaternion.Euler(vec(pieces[x.name], 0, 0)) end
end)
events.on("sceneLoaded", function(_, _, additive) if not additive then looking = nil end end)
core.undo(stop)

return inspect
