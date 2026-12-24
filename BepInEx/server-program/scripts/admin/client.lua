-- The admin menu. F5 or /admin. Only admins get anything to see.
local state, page, sure, next_look = nil, 1, nil, 0
local output, line, editing = {}, "", {}
local reason, hours, chosen, serial, off = "", "", nil, "", nil

on("state", function(t) state = t end)
on("line", function(l) output[#output + 1] = l if #output > 200 then table.remove(output, 1) end end)
local function tell(...) server.send("do", ...) end

local function scripts(g)
  if #state.scripts == 0 then g:note("There's nothing in the server's scripts folder.") end
  g:scroll(420, function(g)
    for _, s in ipairs(state.scripts) do
      g:row({ 1, 84 },
        function(g) local now = g:toggle(s.name, s.on, { note = s.description ~= "" and s.description or nil }) if now ~= s.on then s.on = now tell("script", s.id, now) end end,
        function(g) if s.on then g:space(4) if g:button("Restart", { height = 28 }) then tell("restart", s.id) ui.toast(s.name .. " restarted") end end end)
    end
  end)
end

local function people(g) g:scroll(480, function(g)
  for _, p in ipairs(state.people) do
    if g:item(p.name .. (p.account ~= p.name and "  <color=#B5A2CC>" .. p.account .. "</color>" or "") .. (p.admin and "  <color=#7FE08A>admin</color>" or ""), { note = (p.level ~= "" and p.level or "loading") .. ", " .. p.ping .. " ms", height = 44, right = p.id == me.id() and "you" or nil }) then chosen, sure = chosen ~= p.id and p.id or nil, nil end
    if chosen == p.id and p.id ~= me.id() then
      g:row({ 1, 1 }, function(g) if g:button("Go to", { height = 30 }) then tell("goto_", p.id) end end, function(g) if g:button("Bring here", { height = 30 }) then tell("bring", p.id) end end)
      g:row({ 1, 110 }, function(g) reason = g:input("", reason, { placeholder = "Reason", max = 100 }) end, function(g) hours = g:input("", hours, { placeholder = "Hours", max = 5 }) end)
      g:row({ 1, 1 }, function(g) if g:button("Kick", { style = "danger", height = 30 }) then tell("kick", p.id, reason) chosen = nil end end,
        function(g)
          if g:button(sure and "Really ban?" or hours ~= "" and "Ban for " .. hours .. " h" or "Ban for good", { style = "danger", height = 30, tip = "By serial and hardware" }) then
            if sure then tell("ban", p.id, reason, tonumber(hours)) sure, chosen = nil, nil else sure = true end
          end
        end)
      g:line()
    end
  end
  g:title("Admins")
  for _, a in ipairs(state.admins) do
    g:row({ 1, 96 }, function(g) g:item(a.name, { note = a.here and "here" or "not here", height = 44 }) end, function(g) g:space(7)
      if g:button(off == a.id and "Really?" or "Remove", { height = 28, style = off == a.id and "danger" or nil }) then if off == a.id then off = nil tell("demote", a.id) else off = a.id end end end)
  end
  g:row({ 1, 96 }, function(g) serial = g:input("", serial, { placeholder = "Serial of a new admin", max = 40, password = true }) end, function(g) if g:button("Add", { enabled = #(serial:gsub("%W", "")) == 32 }) then tell("promote", serial) serial = "" end end)
  g:note("They type serial into their F8 console, click it to copy, and send it to you. Names don't count, anybody can change theirs.")
  if #state.bans == 0 then return end
  g:title("Banned")
  for _, b in ipairs(state.bans) do
    g:row({ 1, 84 }, function(g) g:item(b.name, { note = (b.reason ~= "" and b.reason .. ", " or "") .. (b["until"] and "until " .. b["until"] or "for good"), height = 44 }) end, function(g) g:space(7) if g:button("Unban", { height = 28 }) then tell("unban", b.id) end end)
  end
end) end

local function field(g, key, label, o)
  local now = tostring(state.settings[key] or "")
  local v, entered = g:input(label, editing[key] or now, o)
  if v ~= (editing[key] or now) then editing[key] = v end
  if editing[key] and editing[key] ~= now and (g:button("Save", { height = 28 }) or entered) then
    local new = editing[key]
    if type(state.settings[key]) == "number" then new = tonumber(new) end
    if new ~= nil then state.settings[key] = new tell("set", key, new) end
    editing[key] = nil
  end
end
local function switch(g, key, label, note)
  local v = state.settings[key] == true
  local now = g:toggle(label, v, { note = note })
  if now ~= v then state.settings[key] = now tell("set", key, now) end
end

local function settings(g)
  g:scroll(470, function(g)
    field(g, "name", "Name", { max = 40 })
    field(g, "description", "Description", { max = 120 })
    field(g, "password", "Password", { max = 40, placeholder = "none" })
    field(g, "players", "Players at most", { max = 2 })
    switch(g, "pvp", "PvP")
    switch(g, "loot", "Shared loot", "One picks it up, everybody gets it")
    switch(g, "roam", "Leaving the level", "Off: only scripts move people")
    switch(g, "warp", "Warping to each other")
    switch(g, "same_pc", "Two games on one PC")
    local modes = { "all", "near", "off" }
    local was = contains(modes, state.settings.voice) or 1
    local now = g:choice("Voice chat", { "Everybody hears everybody", "Only who's close by", "Off" }, was)
    if now ~= was then state.settings.voice = modes[now] tell("set", "voice", modes[now]) end
    if state.settings.voice == "near" then field(g, "voice_range", "How far a voice carries, in metres", { max = 3 }) end
    g:line()
    local s = state.settings.spawn or {}
    local at = s.at and " at " .. round(s.at[1]) .. ", " .. round(s.at[2]) .. ", " .. round(s.at[3]) or ""
    g:note("Everybody starts in " .. tostring(s.level) .. at .. ".")
    if g:button("Start people where I stand") then tell("spawn") end
  end)
end

local function console(g)
  g:scroll(380, function(g)
    if #output == 0 then g:note("The server's own console. Type help.") end
    for i = #output, 1, -1 do g:text(output[i], { size = 14, gap = 3, color = output[i]:sub(1, 2) == "> " and "accent" or "text" }) end
  end)
  local entered
  line, entered = g:input("", line, { placeholder = "help", max = 200, history = "admin", stay = true })
  if entered and trim(line) ~= "" then output[#output + 1] = "> " .. line tell("console", line) line = "" end
end

local window = ui.window{
  title = "Admin", key = "F5", width = 520,
  draw = function(g)
    if not me.admin() then g:note("You're not an admin on this server.") return end
    if time() > next_look then next_look = time() + 3 server.send("look") end
    if not state then g:note("Asking the server...") return end
    page = g:tabs({ "Scripts", "People", "Settings", "Console" }, page)
    if page == 1 then scripts(g) elseif page == 2 then people(g) elseif page == 3 then settings(g) else console(g) end
  end,
  toggled = function(open) if open then next_look = 0 end end,
}
on("open", function() window.open() end)
