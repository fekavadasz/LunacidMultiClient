-- Characters to choose from, and the nameplates. The menus around them are the client's (F10).

-- ---------------------------------------------------------------- characters

-- The portraits hang on the game's menu object, which the main menu has as well: no save needed to pick one.
local faces
--- The three pictures of your own (LUNACID_Data/EX1_IMG.png and so on) come out of the game without a name. Nobody could say which one was picked.
local CUSTOM = "Custom 1"
local function christen(m) if m and m.C_ART and m.C_ART.Length > 11 then for i = 9, 11 do local s = m.C_ART[i] if s and (s.name or "") == "" then s.name = "Custom " .. i - 8 end end end end
for _, f in ipairs{ "OnEnable", "OnApplicationFocus" } do hook.after("Load_IMG", f, function(self) christen(self.HUD) end) end
events.on("sceneLoaded", function(_, _, additive) if not additive then faces = nil end end)
function portraits()
  if faces then return faces end
  for _, m in each(Resources.FindObjectsOfTypeAll(Menus)) do
    if m.C_ART and m.C_ART.Length > 1 then
      christen(m)
      local r, seen = {}, {}
      for _, s in each(m.C_ART) do if s and not seen[s.name] then seen[s.name] = true r[#r + 1] = s end end
      faces = r
      return r
    end
  end
  return {}
end

function current_portrait()
  local d, m = game.data(), con() and con().MENU
  local s = d and m and m.C_ART and m.C_ART[d.PLAYER_ART]
  return s and s.name or account_portrait()
end
--- What's picked under Settings > Account. Nothing yet: the first of your own pictures, which is what "" has always shown.
function account_portrait() return settings.character ~= "" and settings.character or CUSTOM end
--- Is that a picture that only this PC has?
function own_portrait(name) return tostring(name):find("^Custom %d$") ~= nil end

--- Into the save that's open. Friends get told automatically.
function wear(name)
  local d, m = game.data(), con() and con().MENU
  if name == "" or not d or not m or not m.C_ART then return end
  for i, s in each(m.C_ART) do if s and s.name == name then d.PLAYER_ART = i return end end
end
--- Your account's picture. It's your body too, until a server gives you one (see DO.model in ops.lua): then each stays what it is.
function choose_portrait(name) settings.character = name if not (session.Online and join.given) then wear(name) end end
events.on("together.session", function() join.given = nil end)

function forget_portraits() faces = nil end

-- ---------------------------------------------------------------- nameplates

ui.hud(function(g, w, h)
  if not session.Online then return end
  local p = me()
  local cam = p and p.CAM1
  if not cam then return end
  for _, r in pairs(remotes) do
    if alive(r.body) then
      -- viewport space, because the game renders at its own low resolution
      local v = cam:WorldToViewportPoint(r.body.position + vec(0, r:plate(), 0))
      if v.z >= 0.3 and v.z <= (r.crouched and 10 or 60) then                -- sneaking hides your name from afar
        local x, y, hp = v.x * w, (1 - v.y) * h, clamp(r.health, 0, 1)
        g:write(x - 110, y - 25, 220, 20, r.info.Name, { align = "center", size = 15, color = r.tint, shadow = 0.9 })
        if rules.voice ~= "off" then
          local plain = ui.plain(r.info.Name)
          if r.plate_name ~= plain then r.plate_name, r.plate_wide = plain, g:measure(plain, { size = 15 }) end
          local t, c = voice.icon(voice.state(r.id))
          g:image(x + r.plate_wide / 2 + 5, y - 24, 18, 18, t, { color = c })
        end
        g:rect(x - 33, y - 3, 66, 5, { color = Color(0, 0, 0, 0.65) })
        if hp > 0 then g:rect(x - 32, y - 2, 64 * hp, 3, { color = Color.Lerp("#F0204A", "#7FE08A", hp) }) end
      end
    end
  end
  if pvp.protected() then
    g:write(w / 2 - 120, h * 0.79, 240, 28, "Spawn protection", { align = "center", size = 15, shadow = 0.9 })
  end
end)
