--[[ Voice chat. The microphone and the sound are in C# (src/Voice.cs); this decides when you talk, tells the others whether you can,
     and shows who's speaking. The server says who hears whom ("voice" in its server.json), everything else is yours:
     Settings > Server settings, while you're on a server.

     voice.state(id)      "speaking", "idle" (has a microphone), "none" (hasn't, or it's switched off) or "muted" (by you) ]]
local V = core.voice()
local voice = { MODES = { "push", "toggle", "open" }, keep = config({ on = true, mode = "push", device = "", gain = 1, volume = 1, gate = 0.02 }, "lunacid.voice"), test = false }
local keep = voice.keep
local can = {}                                   -- id -> have they got a microphone?
local latched, was_down, told, seen = false, false, nil, {}

local function here() return session.Online and join.stage == "playing" and rules.voice ~= "off" end
function voice.allowed() return rules.voice ~= "off" end
function voice.devices() return totable(V:Devices()) end
function voice.meter() return V.Level, V.Speaking, V.HasMic, V.Problem end
function voice.state(id)
  if not voice.allowed() then return "none" end
  if id == session.MyId then return not V.HasMic and "none" or V.Speaking and not V.Echo and "speaking" or "idle" end
  if V:Muted(id) then return "muted" end
  if V:Talking(id) then return "speaking" end
  return can[id] and "idle" or "none"
end
function voice.mute(id, on) if id ~= session.MyId then V:Mute(id, on == true) end end
function voice.muted(id) return V:Muted(id) end

local ICONS = { speaking = "speaking", idle = "idle", none = "none", muted = "muted" }
local COLORS = { speaking = "#7FE08A", idle = "#D8CBE6", none = "#8A7F95", muted = "#FF8A9A" }
local HERE = mod.path("voice") .. "/"                                        -- whole, since other mods ask too and a bare name is looked for in theirs
function voice.icon(state) return assets.texture(HERE .. (ICONS[state] or "none") .. ".png"), COLORS[state] or COLORS.none end

function voice.read(id, r) if rules.voice ~= "off" then V:Receive(id, r) end end
function voice.read_info(id, r) can[id] = r:u8() == 1 end

local function key_down()
  local b = mods.get("lunacid.basics")
  if not b or not b.held or ui.typing() or b.listening and b.listening() then return false end
  return b.held("Voice") == true
end

events.on("update", function()
  V.Volume, V.Gain, V.Gate = keep.volume, keep.gain, keep.gate
  if V.Device ~= keep.device then V.Device = keep.device end
  if not here() then
    if V.Listen then V.Listen, V.Talk, V.Open, V.Echo, voice.test, latched, told = false, false, false, false, false, false, nil V:Clear() end
    return
  end
  V.Line, V.Listen = session, keep.on
  V.Echo = voice.test == true and ui.pointer() == true                      -- only while you're in the menu
  if not V.Echo then voice.test = false end
  local down = key_down()
  if down and not was_down and keep.mode == "toggle" then latched = not latched end
  was_down = down
  if keep.mode ~= "toggle" then latched = false end
  V.Open = keep.mode == "open"
  V.Talk = keep.mode == "push" and down or keep.mode == "toggle" and latched or V.Echo and keep.mode ~= "open"
  -- the others hear once whether I can talk, and so does everybody who comes later
  local mine, new = V.HasMic and 1 or 0, false
  for id in each(session.Players) do if not seen[id] then seen[id] = true new = new or id ~= session.MyId end end
  for id in pairs(seen) do if not session.Players[id] then seen[id], can[id] = nil, nil V:Forget(id) end end
  if mine ~= told or new then told = mine session:Send("voice_info", packet():u8(mine)) end
  local near = rules.voice == "near" and rules.voice_range or 0
  for id, r in pairs(remotes) do V:Place(id, near > 0 and r:here() and alive(r.body) and r.body or nil, near) end
end)
events.on("together.session", function() can, seen, told, latched = {}, {}, nil, false V:Clear() end)
core.undo(function() V.Listen, V.Line = false, nil V:Clear() end)

--- Bottom left: my own microphone and name while it's live. On the right: who's speaking, also from other places.
ui.hud(function(g, w, h)
  if not here() or not keep.on then return end
  if V.Speaking or latched or keep.mode == "open" and V.HasMic then
    local t, c = voice.icon(V.Speaking and "speaking" or "idle")
    g:image(20, h - 78, 24, 24, t, { color = c })
    local p = session.Players[session.MyId]
    g:write(50, h - 80, 260, 24, p and p.Name or player_name(), { size = 15, color = V.Speaking and "text" or "dim", shadow = 0.9 })
    if V.Speaking then g:rect(51, h - 56, 60 * clamp(V.Level * 4, 0.04, 1), 2, { color = c }) end
  elseif key_down() and keep.mode == "push" and not V.HasMic then
    local t, c = voice.icon("none")
    g:image(20, h - 78, 24, 24, t, { color = c }) g:write(50, h - 78, 260, 24, "No microphone", { size = 14, color = "dim", shadow = 0.9 })
  end
  local y = h * 0.36
  for id, p in each(session.Players) do
    if id ~= session.MyId and V:Talking(id) then
      local t, c = voice.icon("speaking")
      g:image(w - 44, y, 22, 22, t, { color = c })
      g:write(w - 260, y, 210, 22, p.Name, { size = 15, align = "right", shadow = 0.9 })
      y = y + 28
    end
  end
end)
return voice
