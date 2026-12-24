--[[ Characters that aren't in the game: a portrait, which the body is made from like everybody else's, or a model of its own.
     A model with bones walks, crouches and swings like the figure does, one without stands there. No portrait: one is taken of the model.
     looks.add("Frog Knight", { portrait = "C:/.../frog.png", model = "C:/.../frog.glb", scale = 1, turn = 180 }) ]]
local looks = { all = {} }
local counts = {}                                 -- how many portraits a menu had before us, by its number

local function put()
  local extra = {}
  for _, n in ipairs(keys(looks.all)) do extra[#extra + 1] = looks.all[n].sprite end
  for _, m in each(Resources.FindObjectsOfTypeAll(Menus)) do
    if m.C_ART and m.C_ART.Length > 1 then
      local id = m:GetInstanceID()
      if #extra > 0 or counts[id] then
        counts[id] = counts[id] or m.C_ART.Length
        local l = {}
        for i = 0, counts[id] - 1 do l[i + 1] = m.C_ART[i] end
        for _, s in ipairs(extra) do l[#l + 1] = s end
        m.C_ART = array("UnityEngine.Sprite", l)
      end
    end
  end
  forget_portraits()
end

function looks.add(name, o)
  local s = o.portrait and assets.sprite(o.portrait, true) or assets.sprite(assets.portrait(o.model, o.turn))
  s.name = name
  looks.all[name] = { sprite = s, model = o.model, scale = o.scale or 1, turn = o.turn or 0, arms = o.arms or 1 }
  put()
  core.undo(function()
    -- nobody may be left holding a number that means nothing any more
    local d = game.data()
    if d and current_portrait() == name then d.PLAYER_ART = 0 end
    looks.all[name] = nil
    put()
  end)
end
events.on("sceneLoaded", function(_, _, additive) if not additive then counts = {} if next(looks.all) then put() end end end, -50)

-- A save that remembers portrait number 60 would break the game without the server that brought it.
hook.before("Save", "SAVE_FILE", function(_, call)
  local d = call.CON and call.CON.CURRENT_PL_DATA
  if call.skip or not d or not looks.all[current_portrait()] then return end
  call.data.art = d.PLAYER_ART
  d.PLAYER_ART = join.portrait_number(settings.character) or 0
  if looks.all[settings.character] then d.PLAYER_ART = 0 end
end, -900)
hook["finally"]("Save", "SAVE_FILE", function(_, call) if call.data.art then call.CON.CURRENT_PL_DATA.PLAYER_ART = call.data.art end end)

return looks
