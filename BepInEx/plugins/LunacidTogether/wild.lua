--[[ The part of the game a server's client script may touch: players, weapons, rings and enemies, and only through these
     stand-ins. They show numbers, texts, switches and vectors, they take numbers, switches and vectors, and of the functions
     only the ones listed here. The real objects never leave this file.

     game.player()  game.control()          stand-ins for Player_Control_scr and CONTROL
     hook.before("Weapon_scr", "OnFire", function(weapon, call) ... end)      also hook.after and hook.finally ]]
local WRITE = { Player_Control_scr = true, Weapon_scr = true, Magic_scr = true, AI_simple = true }
local READ = { CONTROL = true, PlayerData = true, SystemData = true }
local CALL = {
  Player_Control_scr = { CalculateJumpVerticalSpeed = function(p) return p:CalculateJumpVerticalSpeed() end },
  Weapon_scr = { Block = function(w, stage) w:Block(stage) end, OnFire = function(w, state) w:OnFire(state) end, Reset = function(w, on) w:Reset(on == true) end },
  Magic_scr = { Cast = function(m) m:Cast() end },
}
local EXTRA = {
  Weapon_scr = { cancel_wait = function(w) if w.wait_action then w:StopCoroutine(w.wait_action) end end },        -- the click it was going to do by itself
  Magic_scr = { dim = function(m, on) if m.ICON_SPR then local k = m.MAG_COLOR m.ICON_SPR.color = on and Color(k.r * 0.3, k.g * 0.3, k.b * 0.3, k.a) or k end end },      -- its picture in the slot
}

return function(E, box, name, out, V3, finite, fn, handle)
  local real, page_of, plain = {}, {}, {}
  local show

  --- What may go in: a number, a switch or a vector, whatever kind of vector the place needs.
  local function inward(v, now)
    local t = type(v)
    if t == "number" then if v ~= v then error("that isn't a number", 3) end return v end
    if t == "boolean" then return v end
    if t == "table" then if typeof(now) == "Vector2" then return Vector2(finite(v.x), finite(v.y)) end return V3(v) end
    error("only numbers, true, false and vec can be put in there", 3)
  end

  local function stand_in(class, x)
    local p, calls = {}, {}
    for f, go in pairs(CALL[class] or {}) do
      calls[f] = function(_, v)
        if not alive(x) then return nil end
        local r
        if v == nil then r = go(x) else r = go(x, inward(v)) end
        if r == nil then return nil end
        return show(r)
      end
    end
    for f, g in pairs(EXTRA[class] or {}) do calls[f] = function(_, v) if alive(x) then g(x, v == true) end end end
    real[p] = x
    return setmetatable(p, {
      __index = function(_, k) if calls[k] then return calls[k] end if type(k) ~= "string" or not alive(x) then return nil end return show(x[k]) end,
      __newindex = function(_, k, v)
        if not WRITE[class] then error(class .. " can only be read", 2) end
        if alive(x) then x[k] = inward(v, x[k]) end
      end,
      __tostring = function() return class end,
      __metatable = false,
    })
  end

  show = function(x)
    local t = type(x)
    if t == "number" or t == "string" or t == "boolean" or x == nil then return x end
    if t ~= "userdata" then return nil end
    local k = typeof(x)
    if k == "Vector3" then return out(x) end
    if k == "Vector2" then return E.vec(x.x, x.y, 0) end
    if k == "InputValue" then local ok, v = pcall(generic, x, "Get", "Single") return ok and v or nil end
    if WRITE[k] or k == "CONTROL" then
      if not alive(x) then return nil end
      local id = x:GetInstanceID()                                          -- the same object is always the same stand-in, so == works
      if not page_of[id] then page_of[id] = stand_in(k, x) end
      return page_of[id]
    elseif READ[k] then
      local p = plain[k]
      if not p or p.x ~= x then p = { x = x, page = stand_in(k, x) } plain[k] = p end
      return p.page
    end
  end

  E.game = {
    player = function() return show(me()) end,
    control = function() return show(con()) end,
    alive = function(p) return p ~= nil and real[p] ~= nil and alive(real[p]) == true end,
    --- The game's own clock and the length of one physics step. time() goes on while the game stands still, this doesn't.
    clock = function() return Time.time end,
    step = function() return Time.fixedDeltaTime end,
    --- What a skill is worth: 0 = speed from SPD, 1 = jump height from DEX.
    stat = function(which, points) return StaticFuncs.calcStat(math.floor(finite(which)), math.floor(finite(points)), nil) end,
  }

  E.hook = {}
  for _, when in ipairs{ "before", "after", "finally" } do
    --- f(object, call). call[1] or call.name is an argument, call.data a table of your own for this one call, call.ran, call.skip, call.result.
    --- before: return false and the game's own function doesn't run.
    E.hook[when] = function(class, method, f, order)
      class, method = tostring(class), tostring(method)
      if not WRITE[class] and class ~= "CONTROL" then error("hooks work on Player_Control_scr, CONTROL, Weapon_scr, Magic_scr and AI_simple. For the rest there's on_call", 2) end
      fn(f)
      local h
      box:own(function()
        h = hook[when](class, method, function(self, call)
          local page = setmetatable({}, {
            __index = function(_, k)
              if k == "data" then local d = call.data d[name] = d[name] or {} return d[name] end
              return show(call[k])
            end,
            __newindex = function(_, k, v)
              if k == "result" then if type(v) == "number" or type(v) == "boolean" then call.result = v end return end
              if k == "data" or k == "skip" or k == "ran" or k == "original" or k == "error" or k == "method" then error("call." .. k .. " can't be set", 2) end
              call[k] = inward(v, call[k])
            end,
            __metatable = false,
          })
          if f(show(self), page) == false then return false end
        end, clamp(math.floor(finite(order)), -1000, 1000))
      end)
      return handle(h)
    end
  end

  -- a level that's gone takes its objects along
  box:own(function() events.on("sceneLoaded", function(_, _, additive) if not additive then real, page_of, plain = {}, {}, {} end end, -3000) end)
end
