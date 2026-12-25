-- T: chat. Colours as in Minecraft: &4red &lbold &r, see src/shared/Codes.cs.
-- Everything goes through the server, so scripts there can read along, answer, and take commands.
local chat = {}
local lines, open_, text, scroll, serial = {}, false, "", 0, 0
local SELECT, PLAIN = { size = 15, rows = 14, shadow = 0.95, select = true }, { size = 15, rows = 10, shadow = 0.95 }
local EDIT = { id = "chat", focus = true, history = "chat", max = 200, shadow = 0.9 }

function chat.add(name, s, color)
  serial = serial + 1
  lines[#lines + 1] = { id = serial, text = name and "&#7FE08A" .. name .. "&r: " .. s or s, color = color or (name and "text" or "dim"), at = Time.unscaledTime }
  if #lines > 120 then table.remove(lines, 1) end
  events.fire("together.chat", name and name .. "&r: " .. s or s)
end

-- < and > would be read as tags on the way, here and on every server. These two look the same in our font.
local function clean(s) return trim((tostring(s):gsub("%c", ""):gsub("<", "‹"):gsub(">", "›"))):sub(1, 200) end

function chat.read_line(sender, r)
  if sender ~= 0 then return end
  local name, s, color = r:str(200), r:str(500), r:str(12)
  chat.add(name ~= "" and name or nil, clean(s), ui.color(color))
end

function chat.send(s) s = clean(s) if s ~= "" and join.stage == "playing" then session:Send("chat", packet():str(s), 0) return true end return false end

--- Has the key just gone down? It's one of the client's, under Settings > Keys. False as well where a server uses it for something that counts more.
local was_down = false
local function asked()
  local b = mods.get("lunacid.basics")
  if not b then return settings.chat_key ~= "" and keydown(settings.chat_key) end
  local now = b.held("Chat") == true
  local new = now and not was_down
  was_down = now
  return new
end

local function close() open_ = false ui.capture(false) end
core.undo(close)

events.on("update", function()
  local ask = asked()                                                             -- every picture, so a key held since before doesn't count
  if join.stage ~= "playing" then if open_ then close() end return end
  if not open_ then
    if not ui.open() and not ui.typing() and not ui.pointer() and ask then open_, text, scroll = true, "", 0 ui.capture(true, true) end
  elseif ui.open() or ui.pointer() then close()
  elseif Input.GetKeyDown(KeyCode.PageUp) then scroll = math.min(scroll + 4, math.max(0, #lines - 8))
  elseif Input.GetKeyDown(KeyCode.PageDown) then scroll = math.max(0, scroll - 4)
  else
    local wheel = Input.mouseScrollDelta.y
    if wheel ~= 0 then scroll = clamp(scroll + (wheel > 0 and 2 or -2), 0, math.max(0, #lines - 8)) end
  end
end)

--[[ Drawn straight onto the game: no box, only a shadow under the letters. While it's open the mouse is free: mark what was
     said and copy it with Ctrl+C or a right click, and turn the wheel for older lines. In the line you write Ctrl+A, C, X, V
     and Z work, up and down bring back what you wrote before. ]]
ui.hud(function(g, w, h)
  if join.stage ~= "playing" then return end
  local y, now = h - 96, Time.unscaledTime
  -- what's on screen now; after nine seconds a line fades unless the chat is open
  local show, last = {}, #lines - (open_ and scroll or 0)
  for i = math.max(1, last - (open_ and 12 or 8) + 1), last do
    local l = lines[i]
    l.alpha = open_ and 1 or clamp(9 - (now - l.at), 0, 1)
    if l.alpha > 0 then show[#show + 1] = l end
  end
  if #show > 0 then g:log(20, y - 4, 760, show, open_ and SELECT or PLAIN) end
  if not open_ then return end
  g:write(20, y, 14, 28, ">", { size = 16, color = "accent", shadow = 0.9 })
  local entered, cancelled
  text, entered, cancelled = g:edit(42, y, 560, 28, text, EDIT)
  if entered then close() chat.send(text) elseif cancelled then close() end
end, true)

events.on("together.session", function() lines = {} end)
return chat
