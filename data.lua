data:extend({
    {
        type = "selection-tool",
        name = "disable-entity-cursor",
        icon = "__disable-entity-cursor__/thumbnail.png",
        icon_size = 1024,
        flags = {"not-stackable", "spawnable"},
        hidden = true,
        subgroup = "tool",
        order = "c[automated-construction]-b[deconstruction-planner]",
        stack_size = 1,
        select = {
            border_color = {r = 1, g = 0.3, b = 0.3},
            mode = {"any-entity"},
            cursor_box_type = "pair"
        },
        alt_select = {
            border_color = {r = 0.3, g = 1, b = 0.3},
            mode = {"any-entity"},
            cursor_box_type = "pair"
        }
    },
    {
        type = "shortcut",
        name = "disable-entity-cursor",
        order = "o[disable-entity-cursor]",
        action = "spawn-item",
        item_to_spawn = "disable-entity-cursor",
        toggleable = true,
        icon = "__disable-entity-cursor__/thumbnail.png",
        icon_size = 1024,
        small_icon = "__disable-entity-cursor__/thumbnail.png",
        small_icon_size = 1024,
    }
})
