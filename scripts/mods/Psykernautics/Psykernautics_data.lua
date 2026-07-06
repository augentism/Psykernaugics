local mod = get_mod("Psykernautics")

local COLOR_KEYS = {
    "red",
    "green",
    "blue",
    "yellow",
    "cyan",
    "magenta",
    "white",
    "orange",
    "purple",
    "teal",
    "lime",
    "pink",
    "brown",
    "black",
    "gray",
    "silver",
}

local function build_options(prefix)
    local options = {}
    for i = 1, #COLOR_KEYS do
        local key = COLOR_KEYS[i]
        options[#options + 1] = {
            text = prefix .. key,
            value = key,
        }
    end
    return options
end

local function clone_options(source)
    local options = {}
    for i = 1, #source do
        local option = source[i]
        options[i] = {
            text = option.text,
            value = option.value,
        }
    end
    return options
end

local function group(setting_id, title_key, widgets)
    return {
        setting_id = setting_id,
        type = "group",
        sub_widgets = widgets,
    }
end

local circle_color_options = build_options("circle_color_")
local outline_color_options = build_options("outline_color_")

-- Color options with "none" option for per-enemy overrides
local color_options_with_none = {
    { text = "outline_color_disabled", value = "disabled" },
    { text = "color_none", value = "none" }
}
for i = 1, #COLOR_KEYS do
    color_options_with_none[#color_options_with_none + 1] = {
        text = "outline_color_" .. COLOR_KEYS[i],
        value = COLOR_KEYS[i],
    }
end

-- Build all group widgets
local group_performance = group("group_performance", "group_performance", {
    {
        setting_id = "max_outline_entities",
        type = "numeric",
        default_value = 60,
        range = { 0, 150 },
        decimals_number = 0,
    },
    {
        setting_id = "outline_limit_scale",
        type = "numeric",
        default_value = 1,
        range = { 0, 2 },
        decimals_number = 2,
    },
})

local group_auto_circle = group("group_auto_circle", "group_auto_circle", {
    {
        setting_id = "enable_auto_circle",
        type = "checkbox",
        default_value = true,
    },
    {
        setting_id = "auto_size_multiplier",
        type = "numeric",
        default_value = 1,
        range = { 0.1, 5 },
        decimals_number = 1,
    },
    {
        setting_id = "auto_transparency",
        type = "numeric",
        default_value = 50,
        range = { 0, 100 },
        decimals_number = 0,
    },
    {
        setting_id = "auto_circle_color",
        type = "dropdown",
        default_value = "red",
        options = clone_options(circle_color_options),
    },
    {
        setting_id = "auto_peril_threshold",
        type = "numeric",
        default_value = 0,
        range = { 0, 100 },
        decimals_number = 0,
    },
    {
        setting_id = "show_radius_debug",
        type = "checkbox",
        default_value = false,
    },
    {
        setting_id = "auto_height_count",
        type = "numeric",
        default_value = 3,
        range = { 1, 10 },
        decimals_number = 0,
    },
})

local group_manual_circle = group("group_manual_circle", "group_manual_circle", {
    {
        setting_id = "enable_manual_circle",
        type = "checkbox",
        default_value = false,
    },
    {
        setting_id = "manual_radius",
        type = "numeric",
        default_value = 5,
        range = { 1, 20 },
        decimals_number = 1,
    },
    {
        setting_id = "manual_size_multiplier",
        type = "numeric",
        default_value = 1,
        range = { 0.1, 5 },
        decimals_number = 1,
    },
    {
        setting_id = "manual_transparency",
        type = "numeric",
        default_value = 50,
        range = { 0, 100 },
        decimals_number = 0,
    },
    {
        setting_id = "manual_circle_color",
        type = "dropdown",
        default_value = "green",
        options = clone_options(circle_color_options),
    },
    {
        setting_id = "manual_peril_threshold",
        type = "numeric",
        default_value = 0,
        range = { 0, 100 },
        decimals_number = 0,
    },
    {
        setting_id = "manual_height_count",
        type = "numeric",
        default_value = 3,
        range = { 1, 10 },
        decimals_number = 0,
    },
    {
        setting_id = "height_projection",
        type = "checkbox",
        default_value = false,
    },
})

local group_circle_outlines = group("group_circle_outlines", "group_circle_outlines", {
    {
        setting_id = "enable_auto_outline",
        type = "checkbox",
        default_value = true,  -- Changed to true so auto circle highlights enemies by default
        sub_widgets = {
            {
                setting_id = "auto_outline_color",
                type = "dropdown",
                default_value = "red",
                options = clone_options(outline_color_options),
            },
        },
    },
    {
        setting_id = "enable_manual_outline",
        type = "checkbox",
        default_value = true,  -- Changed to true so manual circle highlights enemies by default
        sub_widgets = {
            {
                setting_id = "manual_outline_color",
                type = "dropdown",
                default_value = "green",
                options = clone_options(outline_color_options),
            },
        },
    },
})

local group_directional_highlight = group("group_directional_highlight", "group_directional_highlight", {
    {
        setting_id = "highlight_direction_mode",
        type = "dropdown",
        default_value = "full",
        options = {
            { text = "highlight_direction_full", value = "full" },
            { text = "highlight_direction_half", value = "half" },
            { text = "highlight_direction_viewport", value = "viewport" },
        }
    },
    {
        setting_id = "highlight_viewport_angle",
        type = "numeric",
        default_value = 90,
        range = { 30, 180 },
        decimals_number = 0,
    },
})

local group_override_highlight = group("group_override_highlight", "group_override_highlight", {
    {
        setting_id = "enable_override_outline",
        type = "checkbox",
        default_value = false,
        sub_widgets = {
            {
                setting_id = "override_outline_color",
                type = "dropdown",
                default_value = "white",
                options = clone_options(outline_color_options),
            },
            {
                setting_id = "override_transparency",
                type = "numeric",
                default_value = 50,
                range = { 0, 100 },
                decimals_number = 0,
            },
            {
                setting_id = "override_min_distance",
                type = "numeric",
                default_value = 0,
                range = { 0, 100 },
                decimals_number = 1,
            },
            {
                setting_id = "override_max_distance",
                type = "numeric",
                default_value = 0,
                range = { 0, 100 },
                decimals_number = 1,
            },
        }
    },
})

local group_outside_highlight = group("group_outside_highlight", "group_outside_highlight", {
    {
        setting_id = "enable_outside_circle",
        type = "checkbox",
        default_value = false,
        sub_widgets = {
            {
                setting_id = "outside_circle_color",
                type = "dropdown",
                default_value = "purple",
                options = clone_options(circle_color_options),
            },
            {
                setting_id = "outside_transparency",
                type = "numeric",
                default_value = 50,
                range = { 0, 100 },
                decimals_number = 0,
            },
            {
                setting_id = "outside_extend_detection",
                type = "checkbox",
                default_value = false,
            },
        }
    },
    {
        setting_id = "enable_outside_outline",
        type = "checkbox",
        default_value = false,
        sub_widgets = {
            {
                setting_id = "outside_outline_mode",
                type = "dropdown",
                default_value = "alternate",
                options = {
                    { text = "outside_outline_alternate", value = "alternate" },
                    { text = "outside_outline_auto", value = "auto" },
                    { text = "outside_outline_manual", value = "manual" },
                    { text = "outside_outline_both", value = "both" },
                },
            },
            {
                setting_id = "outside_outline_color",
                type = "dropdown",
                default_value = "purple",
                options = clone_options(outline_color_options),
            },
            {
                setting_id = "outside_filter_mode",
                type = "dropdown",
                default_value = "all",
                options = {
                    { text = "outside_filter_all", value = "all" },
                    { text = "outside_filter_elites", value = "elites" },
                    { text = "outside_filter_elites_specials", value = "elites_specials" },
                    { text = "outside_filter_specials", value = "specials" },
                    { text = "outside_filter_monsters", value = "monsters" },
                    { text = "outside_filter_specials_elites_monsters", value = "specials_elites_monsters" },
                    { text = "outside_filter_ranged", value = "ranged" },
                },
            },
        }
    },
    {
        setting_id = "outside_min_distance",
        type = "numeric",
        default_value = 15,
        range = { 0, 100 },
        decimals_number = 1,
    },
    {
        setting_id = "outside_max_distance",
        type = "numeric",
        default_value = 30,
        range = { 0, 100 },
        decimals_number = 1,
    },
})

local group_elite_highlight = group("group_elite_highlight", "group_elite_highlight", {
    {
        setting_id = "enable_elite_outlines",
        type = "checkbox",
        default_value = true,
        sub_widgets = {
            {
                setting_id = "elite_color_source",
                type = "dropdown",
                default_value = "per_circle",
                options = {
                    { text = "elite_color_source_circle", value = "circle" },
                    { text = "elite_color_source_single", value = "single" },
                    { text = "elite_color_source_per_circle", value = "per_circle" },
                    { text = "elite_color_source_per_enemy", value = "per_enemy" },
                },
            },
            {
                setting_id = "elite_outline_color",
                type = "dropdown",
                default_value = "yellow",
                options = clone_options(outline_color_options),
            },
            {
                setting_id = "elite_auto_color",
                type = "dropdown",
                default_value = "yellow",
                options = clone_options(outline_color_options),
            },
            {
                setting_id = "elite_manual_color",
                type = "dropdown",
                default_value = "orange",
                options = clone_options(outline_color_options),
            },
            {
                setting_id = "elite_override_color",
                type = "dropdown",
                default_value = "white",
                options = clone_options(outline_color_options),
            },
            {
                setting_id = "elite_outside_color",
                type = "dropdown",
                default_value = "magenta",
                options = clone_options(outline_color_options),
            },
        }
    },
})

local group_highlight_filters = group("group_highlight_filters", "group_highlight_filters", {
    {
        setting_id = "highlight_filter_mode",
        type = "dropdown",
        default_value = "all",
        options = {
            { text = "highlight_filter_all", value = "all" },
            { text = "highlight_filter_elites_only", value = "elites_only" },
            { text = "highlight_filter_specials_only", value = "specials_only" },
            { text = "highlight_filter_elites_or_specials", value = "elites_or_specials" },
            { text = "highlight_filter_elites_specials_monsters", value = "elites_specials_monsters" },
            { text = "highlight_filter_custom", value = "custom" },
        },
        sub_widgets = {
            {
                setting_id = "filter_include_elites",
                type = "checkbox",
                default_value = true,
            },
            {
                setting_id = "filter_include_specials",
                type = "checkbox",
                default_value = true,
            },
            {
                setting_id = "filter_include_monsters",
                type = "checkbox",
                default_value = true,
            },
            {
                setting_id = "filter_include_ranged",
                type = "checkbox",
                default_value = false,
            },
            {
                setting_id = "filter_include_melee",
                type = "checkbox",
                default_value = false,
            },
            {
                setting_id = "filter_include_other",
                type = "checkbox",
                default_value = true,
            },
        }
    },
    -- Line-of-sight toggle: Only highlight enemies you can see
    {
        setting_id = "require_line_of_sight",
        type = "checkbox",
        default_value = false,
    },
})

local group_category_colors = group("group_category_colors", "group_category_colors", {
    {
        setting_id = "category_color_mode",
        type = "dropdown",
        default_value = "circle",
        options = {
            { text = "category_color_mode_circle", value = "circle" },
            { text = "category_color_mode_single", value = "single" },
            { text = "category_color_mode_per_category", value = "per_category" },
        }
    },
    {
        setting_id = "category_default_color",
        type = "dropdown",
        default_value = "white",
        options = clone_options(outline_color_options),
    },
    {
        setting_id = "category_elite_color",
        type = "dropdown",
        default_value = "yellow",
        options = clone_options(outline_color_options),
    },
    {
        setting_id = "category_special_color",
        type = "dropdown",
        default_value = "orange",
        options = clone_options(outline_color_options),
    },
    {
        setting_id = "category_monster_color",
        type = "dropdown",
        default_value = "magenta",
        options = clone_options(outline_color_options),
    },
    {
        setting_id = "category_ranged_color",
        type = "dropdown",
        default_value = "teal",
        options = clone_options(outline_color_options),
    },
    {
        setting_id = "category_melee_color",
        type = "dropdown",
        default_value = "red",
        options = clone_options(outline_color_options),
    },
})

local group_layer_priorities = group("group_layer_priorities", "group_layer_priorities", {
    {
        setting_id = "priority_override",
        type = "numeric",
        default_value = 1,
        range = { 1, 5 },
        decimals_number = 0,
    },
    {
        setting_id = "priority_elite",
        type = "numeric",
        default_value = 2,
        range = { 1, 5 },
        decimals_number = 0,
    },
    {
        setting_id = "priority_auto",
        type = "numeric",
        default_value = 3,
        range = { 1, 5 },
        decimals_number = 0,
    },
    {
        setting_id = "priority_manual",
        type = "numeric",
        default_value = 4,
        range = { 1, 5 },
        decimals_number = 0,
    },
    {
        setting_id = "priority_outside",
        type = "numeric",
        default_value = 5,
        range = { 1, 5 },
        decimals_number = 0,
    },
})

-- Per-Enemy Color Overrides
local group_per_enemy_colors = group("group_per_enemy_colors", "group_per_enemy_colors", {
    {
        setting_id = "enable_per_enemy_colors",
        type = "checkbox",
        default_value = false,
    },
    -- Elites (Melee)
    {
        setting_id = "enemy_color_renegade_executor",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_chaos_ogryn_executor",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_cultist_mutant",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_renegade_berzerker",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_cultist_berzerker",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_chaos_ogryn_bulwark",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    -- Elites (Ranged)
    {
        setting_id = "enemy_color_renegade_gunner",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_renegade_rifleman",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_cultist_gunner",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_chaos_ogryn_gunner",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    -- Specials
    {
        setting_id = "enemy_color_cultist_flamer",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_renegade_flamer",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_cultist_grenadier",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_renegade_grenadier",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_renegade_sniper",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_renegade_netgunner",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_cultist_shocktrooper",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_renegade_shocktrooper",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_cultist_assault",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_renegade_assault",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_chaos_hound",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_chaos_poxwalker_bomber",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_cultist_holy_stubber_gunner",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_renegade_plasma_gunner",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_renegade_twin_captain_two",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_renegade_twin_captain",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_cultist_ritualist",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    -- Monsters
    {
        setting_id = "enemy_color_chaos_plague_ogryn",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_chaos_plague_ogryn_sprayer",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_chaos_spawn",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_chaos_beast_of_nurgle",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
    {
        setting_id = "enemy_color_chaos_daemonhost",
        type = "dropdown",
        default_value = "none",
        options = clone_options(color_options_with_none),
    },
})

local group_maintenance = group("group_maintenance", "group_maintenance", {
    {
        setting_id = "reset_highlights",
        type = "checkbox",
        default_value = false,
    },
    -- Note: DMF does not support multi-line text input (textbox type)
    -- The enemy_color_overrides feature would need to be implemented differently
    -- {
    --     setting_id = "enemy_color_overrides",
    --     type = "textbox",  -- Not a valid DMF widget type
    --     default_value = "",
    --     num_lines = 5,
    --     tooltip = "enemy_color_overrides_description",
    -- },
})

return {
    name = mod:localize("mod_name"),
    description = mod:localize("mod_description"),
    is_togglable = true,
    options = {
        widgets = {
            group_performance,
            group_auto_circle,
            group_manual_circle,
            group_circle_outlines,
            group_directional_highlight,
            group_override_highlight,
            group_outside_highlight,
            group_elite_highlight,
            group_highlight_filters,
            group_category_colors,
            group_layer_priorities,
            group_per_enemy_colors,
            group_maintenance,
        }
    }
}

