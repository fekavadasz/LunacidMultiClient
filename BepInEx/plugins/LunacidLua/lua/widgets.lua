-- F1: which Lua mods run, what they say, and a line to try things in.
local tab, search, line, history = 1, "", "", {}

--- Turns a mod on or off, or starts it again (on == nil), and says how it went.
local function switch(m, on)
  if on == nil then mods.restart(m.id) else mods.set(m.id, on) end
  after(0, function()                         -- behind the switching, that waits for the next picture as well
    for _, n in ipairs(mods.list()) do
      if n.id == m.id then ui.toast(n.name .. (n.error and " didn't start" or n.off and " is off" or on == nil and " restarted" or " is on"), { color = n.error and "bad" or nil }) end
    end
  end, true)
end

--- The client itself runs as two mods inside one DLL. To a player it's one thing, so it's one line here.
local function listed()
  local r, client = {}, nil
  for _, m in ipairs(mods.list()) do
    if m.id == "lunacid.basics" or m.id == "lunacid.together" then
      if m.error then m.error = m.name .. ": " .. m.error end
      if client then client.running, client.error = client.running and m.running, client.error or m.error
      else client = m r[#r + 1] = m end
      client.id, client.name, client.description = "lunacid.client", "Lunacid Client", "Playing with others, your keys, your crosshair and how you see your weapon. F10 opens its menu."
    else r[#r + 1] = m end
  end
  return r
end

ui.window{
  id = "lua", key = "F1", title = "Lua", subtitle = "Lunacid Lua " .. LUNACID_LUA, width = 540,
  draw = function(g)
    tab = g:tabs({ "Mods", "Console" }, tab)
    if tab == 1 then
      local l = listed()
      if #l == 0 then g:note("No Lua mods yet. Put a folder with a mod.json and a main.lua into BepInEx/plugins.") end
      table.sort(l, function(a, b) if a.own ~= b.own then return a.own end return a.name:lower() < b.name:lower() end)      -- own ones first, and nothing jumps when one starts again
      for _, m in ipairs(l) do
        g:card(function(g)
          local about = m.error and "Stopped: " .. m.error or m.description ~= "" and m.description or (m.author ~= "" and "by " .. m.author or m.id)
          if m.own then
            g:row({ 1, 84 }, function(g)
              local on = g:toggle(m.name .. "  " .. m.version, not m.off, { note = about })
              if on == m.off then switch(m, on) end
            end, function(g) if not m.off then g:space(4) if g:button("Restart", { height = 28, tip = "Reads its files again" }) then switch(m) end end end)
          else
            g:row({ 3, 90 }, function(g)
              g:text(m.name .. "  " .. m.version, { gap = 2 })
              g:note(about)
            end, function(g) g:text(m.running and "part of the client" or "off", { color = m.running and "dim" or "bad", align = "right" }) end)
          end
        end, (m.running or m.off) and {} or { color = "bad" })
      end
      g:row({ 1, 1 }, function(g) if g:button("Reload all mods", { tip = "Reads every file again. Handy while writing a mod." }) then mods.reload() ui.toast("Lua mods reloaded") end end,
        function(g) if g:button("Open the mods folder") then core.show(core.game .. "/BepInEx/plugins") end end)
      g:note("The guide is in BepInEx/plugins/LunacidLua/docs.")
    else
      local l = core.lines(200)
      g:scroll(360, function(g)
        if #l == 0 then g:note("Nothing yet. print(...) in a mod shows up here.") end
        for i = #l, 1, -1 do g:text(l[i].text, { size = 13, color = l[i].error and "bad" or "text", gap = 3 }) end
      end)
      local enter
      line, enter = g:input("", line, { placeholder = "game.player().transform.position", max = 400, history = "lua", stay = true })
      g:row({ 1, 1 }, function(g) if g:button("Run", { style = "primary" }) then enter = true end end, function(g) if g:button("Clear") then core.clear() end end)
      if enter and trim(line) ~= "" then
        print("> " .. line)
        local ok, r = pcall(core.eval, "return " .. line)
        if not ok then ok, r = pcall(core.eval, line) end
        if type(r) == "table" then local s, e = pcall(json.encode, r) if s then r = e end end
        print(tostring(r))
        if ok then line = "" end
      end
    end
  end,
}
