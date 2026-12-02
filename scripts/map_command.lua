-- map_command.lua — !map <map> changes the round's map, for anyone in the chat.
--
-- The map is any .pms in data/maps, not only the server's rotation: !map ctf_Rotten,
-- !map ctf_rotten, or just !map rotten (a bare name is tried as it is, then with ctf_).
-- The round ends at once, as an admin's map command does; the answer goes into the chat.

local function clean(text)
    text = text:gsub("^%s+", ""):gsub("%s+$", "")
    return (text:gsub("%.[Pp][Mm][Ss]$", ""))
end

local function change_map(name)
    local tries = {name}
    if not name:find("_", 1, true) then table.insert(tries, "ctf_" .. name) end
    for _, candidate in ipairs(tries) do
        if server.next_map(candidate) then return candidate end
    end
    return nil
end

server.on("chat", function(slot, text)
    local command, argument = text:match("^!(%a+)%s*(.-)%s*$")
    if command ~= "map" then return end
    local name = clean(argument)
    if name == "" then
        server.say_to(slot, "Usage: !map <map>, for example !map ctf_Rotten")
        return true
    end
    local changed = change_map(name)
    if changed then
        server.say("Changing map to " .. changed)
    else
        server.say_to(slot, "No map named " .. name .. " on this server.")
    end
    return true
end)
