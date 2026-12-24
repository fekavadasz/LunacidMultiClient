-- F1: which Lua mods run, what they say, and a line to try things in.
local tab, search, line, history = 1, "", "", {}

ui.window{
  id = "lua", key = "F1", title = "Lua", subtitle = "Lunacid Lua " .. LUNACID_LUA, width = 540,
  draw = function(g)
    tab = g:tabs({ "Mods", "Console" }, tab)
    if tab == 1 then
      local l = mods.list()
      if #l == 0 then g:note("No Lua mods yet. Put a folder with a mod.json and a main.lua into BepInEx/plugins.") end
      for _, m in ipairs(l) do
        g:card(function(g)
          g:row({ 3, 90 }, function(g)
            g:text(m.name .. "  " .. m.version, { gap = 2 })
            g:note(m.error and "Stopped: " .. m.error or m.description ~= "" and m.description or (m.author ~= "" and "by " .. m.author or m.id))
          end, function(g) g:text(m.running and "running" or "off", { color = m.running and "good" or "bad", align = "right" }) end)
        end, m.running and {} or { color = "bad" })
      end
      g:row({ 1, 1 }, function(g) if g:button("Reload all mods", { style = "primary", tip = "Reads every file again. Handy while writing a mod." }) then mods.reload() ui.toast("Lua mods reloaded") end end,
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
