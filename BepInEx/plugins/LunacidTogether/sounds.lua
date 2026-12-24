--[[ Sounds and music the server plays: server.sound, server.music. The files are its own, they came over with its scripts. One piece of
     music at a time; while it plays, the game's own is quiet, and how loud it is hangs on everybody's own Settings > Audio > Music. ]]
local sounds = {}
local on, waiting, music, quiet = {}, {}, nil, false

local function fade(s, to, seconds) s.from, s.to, s.at, s.for_ = s.now, to, Time.unscaledTime, math.max(0.01, seconds) end
local function drop(s) if alive(s.go) then Object.Destroy(s.go) end on[s.key] = nil if music == s then music = nil end end

local function begin(t, path)
  local ok, clip = pcall(assets.sound, path)
  if not ok then print("The server's sound " .. tostring(t.file) .. ": " .. tostring(clip)) return end
  if on[t.key] then drop(on[t.key]) end
  local s = { key = t.key, script = t.script, music = t.music, loud = clamp(tonumber(t.volume) or 1, 0, 1), now = 0 }
  local gone = Time.unscaledTime - t.heard + math.max(0, tonumber(t.since) or 0)
  if not t.loop and gone >= clip.length then return end
  s.go = GameObject("LL_ServerSound") Object.DontDestroyOnLoad(s.go)
  local a = s.go:AddComponent(AudioSource)
  s.a = a a.playOnAwake = false a.clip = clip a.loop = t.loop == true a.pitch = clamp(tonumber(t.pitch) or 1, 0.1, 3) a.bypassReverbZones = true
  if type(t.at) == "table" then
    local far = clamp(tonumber(t.far) or 40, 1, 500)
    s.go.transform.position = vec(tonumber(t.at[1]) or 0, tonumber(t.at[2]) or 0, tonumber(t.at[3]) or 0)
    a.spatialBlend, a.rolloffMode, a.minDistance, a.maxDistance, s.level = 1, "Linear", far / 10, far, here_name()
  end
  a.volume = 0 a:Play()
  if t.music or gone > 1 then a.time = gone % clip.length end                 -- whoever comes later hears the same place as the others
  if t.music then if music then local old = music fade(old, 0, 1.5) old.ending = true end music = s end
  on[t.key] = s
  if t.music then fade(s, 1, tonumber(t.fade) or 1.5) else s.now = 1 end
end

function sounds.play(t)
  if type(t.script) ~= "string" or type(t.file) ~= "string" then return end
  t.key, t.heard = tostring(t.id or t.script .. "/" .. t.file), Time.unscaledTime
  if t.music then t.key = t.script .. "/music" .. Time.frameCount if t.loop == nil then t.loop = true end end
  waiting[#waiting + 1] = t
end
--- { script, id }: one of them. { script, music = true }: its music. Only { script }: everything of that script.
function sounds.stop(t)
  waiting = filter(waiting, function(w) return not (w.script == t.script and (t.music and w.music or t.id and w.key == t.id or not t.music and not t.id)) end)
  for _, s in pairs(copy(on)) do if s.script == t.script and (t.music and s.music or t.id and s.key == t.id or not t.music and not t.id) then fade(s, 0, s.music and (tonumber(t.fade) or 1.5) or 0.1) s.ending = true if music == s then music = nil end end end
end

local function own_music(on_) local m = GameObject.Find("MUSE") local x = m and m:GetComponent(MUSE_scr) local c = con() if x and c then x:SetVol(on_ and c.CURRENT_SYS_DATA.SETT_MUSE or 1) end end
local again = 0
events.on("update", function()
  if #waiting > 0 then
    for i = #waiting, 1, -1 do
      local t = waiting[i]
      local path = scripts.file(t.script, t.file)
      if path then table.remove(waiting, i) begin(t, path) elseif Time.unscaledTime - t.heard > 120 then table.remove(waiting, i) end
    end
  end
  if next(on) then
    local c = con()
    local loud = c and 1 - c.CURRENT_SYS_DATA.SETT_MUSE or 1
    for _, s in pairs(copy(on)) do
      if s.from then local k = clamp((Time.unscaledTime - s.at) / s.for_, 0, 1) s.now = lerp(s.from, s.to, k) if k >= 1 then s.from = nil end end
      if not alive(s.a) or s.ending and not s.from or not s.a.isPlaying and not AudioListener.pause and not s.a.loop then drop(s)
      else s.a.volume = s.level and s.level ~= here_name() and 0 or s.loud * s.now * (s.music and loud or 1) end
    end
  end
  if (music ~= nil) ~= quiet or quiet and Time.unscaledTime > again then again = Time.unscaledTime + 2 quiet = music ~= nil own_music(not quiet) end
end)
local function silence() waiting = {} for _, s in pairs(copy(on)) do drop(s) end if quiet then quiet = false own_music(true) end end
events.on("together.session", function() if not session.Online then silence() end end)
core.undo(silence)
return sounds
