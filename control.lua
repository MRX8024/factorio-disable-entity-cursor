local function get_area_center(area)
    return {
        x = (area.left_top.x + area.right_bottom.x) / 2,
        y = (area.left_top.y + area.right_bottom.y) / 2
    }
end

local function respond(player, title, stats, area, color)
    if not next(stats) then
        player.create_local_flying_text{
            text = title .. ": no entities affected",
            position = get_area_center(area),
            color = {r = 1, g = 1, b = 0}
        }
        return
    end
    local lines = {}
    for name, count in pairs(stats) do
        table.insert(lines, string.format("%s × %s", count, name))
    end
    local message = title .. ":\n" .. table.concat(lines, "\n")
    player.create_local_flying_text{
        text = message,
        position = get_area_center(area),
        color = color
    }
end

local function toggle_entities_state(event, active_state)
    local player = game.players[event.player_index]
    if event.item ~= "disable-entity-cursor" then return end
    if not player.admin then
        player.print("You are not an admin to do this")
        return
    end
    local stats = {}
    for _, e in pairs(event.entities) do
        if e.valid 
             and e.disabled_by_script ~= nil
             and e.type ~= "character" 
             and e.disabled_by_script == active_state then
            local previous_state = e.disabled_by_script
            e.disabled_by_script = not active_state
            if e.disabled_by_script ~= previous_state then
                stats[e.name] = (stats[e.name] or 0) + 1
            end
        end
    end
    if active_state then
        respond(player, "Enabled entities", stats, event.area, {r = 0, g = 1, b = 0})
    else
        respond(player, "Disabled entities", stats, event.area, {r = 1, g = 0.2, b = 0.2})
    end
end

script.on_event(defines.events.on_player_selected_area, function(event)
    toggle_entities_state(event, false)
end)

script.on_event(defines.events.on_player_alt_selected_area, function(event)
    toggle_entities_state(event, true)
end)
