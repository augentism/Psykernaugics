return {
    mod_name = {
        en = "Psykernautics",
    },
    mod_description = {
        en = "Visualise Psyker peril ranges with customizable circles and layered enemy outlines, including elite colors, override highlights, and optional warnings for foes just outside the blast radius.",
    },
    
    -- Group headers
    group_auto_circle = {
        en = "Auto Circle Settings",
    },
    group_performance = {
        en = "Performance & Limits",
    },
    group_manual_circle = {
        en = "Manual Circle Settings",
    },
    group_circle_outlines = {
        en = "Circle Outline Layers",
    },
    group_directional_highlight = {
        en = "Directional Highlighting",
    },
    group_override_highlight = {
        en = "Override Highlight",
    },
    group_outside_highlight = {
        en = "Outside Highlight",
    },
    group_elite_highlight = {
        en = "Elite Highlight Layer",
    },
    group_highlight_filters = {
        en = "Highlight Filters",
    },
    group_category_colors = {
        en = "Category Colours",
    },
    group_layer_priorities = {
        en = "Layer Priorities",
    },
    group_per_enemy_colors = {
        en = "Per-Enemy Color Overrides",
    },
    max_outline_entities = {
        en = "Maximum Outlined Enemies",
    },
    max_outline_entities_description = {
        en = "Hard cap on the total number of enemies that can be outlined across all layers. Set to 0 for no cap.",
    },
    outline_limit_scale = {
        en = "Outline Limit Multiplier",
    },
    outline_limit_scale_description = {
        en = "Scales the maximum outlined enemies value. Use values below 1.0 to clamp harder, or above 1.0 to allow more outlines.",
    },
    enable_per_enemy_colors = {
        en = "Enable Per-Enemy Colors",
    },
    enable_per_enemy_colors_description = {
        en = "Global toggle for per-enemy color overrides. When disabled, per-enemy colors are ignored unless Elite Color Source is set to 'Per Enemy (Always Active)'.",
    },
    group_maintenance = {
        en = "Maintenance & Overrides",
    },
    
    -- Auto-Detection Circle Settings
    enable_auto_circle = {
        en = "Enable Auto Circle",
    },
    enable_auto_circle_description = {
        en = "Show circle that auto-detects peril explosion radius. Base: 10m, with Crystalline Will talent: 12.5m. Updates in real-time when talent is equipped/removed.",
    },
    auto_size_multiplier = {
        en = "Auto Circle Size Multiplier",
    },
    auto_size_multiplier_description = {
        en = "Size multiplier for the auto-detected explosion radius circle (1.0 = matches the detected radius).",
    },
    auto_transparency = {
        en = "Auto Circle Transparency",
    },
    auto_transparency_description = {
        en = "Transparency for auto circle (0 = invisible, 100 = fully visible)",
    },
    auto_circle_color = {
        en = "Auto Circle Color",
    },
    auto_circle_color_description = {
        en = "Color of the auto-detected explosion radius circle",
    },
    auto_peril_threshold = {
        en = "Auto Circle Peril Threshold",
    },
    auto_peril_threshold_description = {
        en = "Only show auto circle when peril is at or above this percentage (0 = always show). Psyker only.",
    },
    show_radius_debug = {
        en = "Show Radius Debug Info",
    },
    show_radius_debug_description = {
        en = "Show console messages with current explosion radius and talent status. Useful for verifying auto-detection is working.",
    },
    auto_height_count = {
        en = "Auto Circle Height Projection Count",
    },
    auto_height_count_description = {
        en = "Number of circles to project above base level when height projection is enabled (1-10). Each circle is 1 meter apart. Default: 3 circles at +1m, +2m, +3m.",
    },
    
    -- Manual Circle Settings
    enable_manual_circle = {
        en = "Enable Manual Circle",
    },
    enable_manual_circle_description = {
        en = "Show a custom-sized circle with manually specified radius. Useful for marking other distances or having a reference circle.",
    },
    manual_radius = {
        en = "Manual Circle Radius",
    },
    manual_radius_description = {
        en = "Radius for the manual reference circle in meters. Now matches the auto circle behavior (e.g., radius 5 = ~5m radius in-game, radius 10 = ~10m radius). Base explosion radius is 10m. Default: 5m",
    },
    manual_size_multiplier = {
        en = "Manual Circle Size Multiplier",
    },
    manual_size_multiplier_description = {
        en = "Additional size multiplier for the manual circle (1.0 = set radius, higher = larger)",
    },
    manual_transparency = {
        en = "Manual Circle Transparency",
    },
    manual_transparency_description = {
        en = "Transparency for manual circle (0 = invisible, 100 = fully visible)",
    },
    manual_circle_color = {
        en = "Manual Circle Color",
    },
    manual_circle_color_description = {
        en = "Color of the manual circle",
    },
    manual_peril_threshold = {
        en = "Manual Circle Peril Threshold",
    },
    manual_peril_threshold_description = {
        en = "Only show manual circle when peril is at or above this percentage (0 = always show). Psyker only.",
    },
    manual_height_count = {
        en = "Manual Circle Height Projection Count",
    },
    manual_height_count_description = {
        en = "Number of circles to project above base level when height projection is enabled (1-10). Each circle is 1 meter apart. Default: 3 circles at +1m, +2m, +3m.",
    },
    height_projection = {
        en = "Height Projection",
    },
    height_projection_description = {
        en = "Enable vertical stacking of circles at elevated heights. Each circle system uses its own count setting. Note: Base circle (0m) and below circle (-1m) are always shown for better visibility when jumping.",
    },
    
    -- Color options
    circle_color_red = {
        en = "Red",
    },
    circle_color_green = {
        en = "Green",
    },
    circle_color_blue = {
        en = "Blue",
    },
    circle_color_yellow = {
        en = "Yellow",
    },
    circle_color_cyan = {
        en = "Cyan",
    },
    circle_color_magenta = {
        en = "Magenta",
    },
    circle_color_white = {
        en = "White",
    },
    circle_color_orange = {
        en = "Orange",
    },
    circle_color_purple = {
        en = "Purple",
    },
    circle_color_teal = {
        en = "Teal",
    },
    circle_color_lime = {
        en = "Lime",
    },
    circle_color_pink = {
        en = "Pink",
    },
    circle_color_brown = {
         en = "Brown",
    },
    circle_color_black = {
        en = "Black",
    },
    circle_color_gray = {
        en = "Gray",
    },
    circle_color_silver = {
        en = "Silver",
    },
    
    -- Auto Circle Outline Settings
    enable_auto_outline = {
        en = "Enable Auto Circle Enemy Outlines",
    },
    enable_auto_outline_description = {
        en = "Outline enemies that fall within the auto-detected explosion radius circle.",
    },
    auto_outline_color = {
        en = "Auto Outline Color",
    },
    auto_outline_color_description = {
        en = "Color of the enemy outlines for auto circle radius",
    },
    
    -- Manual Circle Outline Settings
    enable_manual_outline = {
        en = "Enable Manual Circle Enemy Outlines",
    },
    enable_manual_outline_description = {
        en = "Outline enemies that fall within the manual circle radius.",
    },
    manual_outline_color = {
        en = "Manual Outline Color",
    },
    manual_outline_color_description = {
        en = "Color of the enemy outlines for manual circle radius",
    },

    -- Directional highlight controls
    highlight_direction_mode = {
        en = "Highlight Coverage",
    },
    highlight_direction_mode_description = {
        en = "Restrict enemy highlighting to the full 360°, only the 180° arc in front of you, or a custom viewport cone.",
    },
    highlight_direction_full = {
        en = "360° (All Around)",
    },
    highlight_direction_half = {
        en = "180° Forward Arc",
    },
    highlight_direction_viewport = {
        en = "Viewport Cone",
    },
    highlight_viewport_angle = {
        en = "Viewport Cone Angle",
    },
    highlight_viewport_angle_description = {
        en = "Field-of-view in degrees to use when coverage is set to Viewport.",
    },
    
    -- Override Highlight Settings
    enable_override_outline = {
        en = "Override Enemy Highlight",
    },
    enable_override_outline_description = {
        en = "Apply a highest-priority outline to enemies inside the largest circle once they reach the specified minimum distance.",
    },
    override_outline_color = {
        en = "Override Outline Color",
    },
    override_outline_color_description = {
        en = "Color used by the override highlight layer.",
    },
    override_transparency = {
        en = "Override Circle Transparency",
    },
    override_transparency_description = {
        en = "Transparency for override circle (0 = invisible, 100 = fully visible)",
    },
    override_min_distance = {
        en = "Override Minimum Distance",
    },
    override_min_distance_description = {
        en = "Only apply the override highlight to enemies at or beyond this distance in meters (0 = immediate).",
    },
    override_max_distance = {
        en = "Override Maximum Distance",
    },
    override_max_distance_description = {
        en = "Limit the override highlight to this distance in meters (0 = use the circle radius).",
    },
    
    -- Elite highlight preferences
    enable_elite_outlines = {
        en = "Enable Elite Highlight Layer",
    },
    enable_elite_outlines_description = {
        en = "Toggle the dedicated elite outline layer. When disabled, elites use the regular circle colors.",
    },
    elite_color_source = {
        en = "Elite Color Source",
    },
    elite_color_source_description = {
        en = "Choose how elite enemies derive their outline color.",
    },
    elite_color_source_circle = {
        en = "Match Circle Colors",
    },
    elite_color_source_single = {
        en = "Single Manual Color",
    },
    elite_color_source_per_circle = {
        en = "Per Circle Colors",
    },
    elite_color_source_per_enemy = {
        en = "Per Enemy (Always Active)",
    },
    elite_outline_color = {
        en = "Elite Outline Color",
    },
    elite_outline_color_description = {
        en = "Fallback color applied to elites when using the single-color source.",
    },
    elite_auto_color = {
        en = "Elite Auto Circle Color",
    },
    elite_manual_color = {
        en = "Elite Manual Circle Color",
    },
    elite_override_color = {
        en = "Elite Override Color",
    },
    elite_outside_color = {
        en = "Elite Outside Color",
    },
    
    -- Elite Highlight Settings
    elite_highlight_mode = {
        en = "Default Highlight Population",
    },
    elite_highlight_mode_description = {
        en = "Quickly choose which enemy categories are eligible for any highlight. Use Custom to fine tune below.",
    },
    highlight_filter_mode = {
        en = "Highlight Filter",
    },
    highlight_filter_mode_description = {
        en = "Fine tune which enemy categories are eligible to receive highlights.",
    },
    elite_highlight_all = {
        en = "All Enemies",
    },
    elite_highlight_elites_only = {
        en = "Elites Only",
    },
    highlight_filter_elites_only = {
        en = "Elites Only",
    },
    highlight_filter_specials_only = {
        en = "Specials Only",
    },
    highlight_filter_elites_or_specials = {
        en = "Elites or Specials",
    },
    highlight_filter_elites_specials_monsters = {
        en = "Elites/Specials/Monsters",
    },
    highlight_filter_custom = {
        en = "Custom Selection",
    },
    highlight_filter_all = {
        en = "All Enemies",
    },
    filter_include_elites = {
        en = "Include Elites",
    },
    filter_include_specials = {
        en = "Include Specials",
    },
    filter_include_monsters = {
        en = "Include Monsters",
    },
    filter_include_ranged = {
        en = "Include Ranged",
    },
    filter_include_melee = {
        en = "Include Melee",
    },
    filter_include_other = {
        en = "Include Other",
    },
    require_line_of_sight = {
        en = "Require Line of Sight",
    },
    require_line_of_sight_description = {
        en = "Only highlight enemies that are visible (not behind walls). When disabled, all enemies within range are highlighted.",
    },
    
    -- Outside Highlight Settings
    enable_outside_circle = {
        en = "Enable Outside Circle",
    },
    enable_outside_circle_description = {
        en = "Show visual circle for the outside radius zone. Independent from outline highlighting.",
    },
    outside_circle_color = {
        en = "Outside Circle Color",
    },
    outside_circle_color_description = {
        en = "Color for the outside radius circle visual indicator.",
    },
    outside_transparency = {
        en = "Outside Circle Transparency",
    },
    outside_transparency_description = {
        en = "Transparency for outside circle (0 = invisible, 100 = fully visible)",
    },
    outside_extend_detection = {
        en = "Extend Enemy Detection",
    },
    outside_extend_detection_description = {
        en = "When enabled, extends enemy search to the outside zone even when outline is disabled. This allows auto/manual colors to 'bleed' into the gap between circle edge and outside minimum. Cool visual effect!",
    },
    enable_outside_outline = {
        en = "Enable Outside Outline",
    },
    enable_outside_outline_description = {
        en = "Highlight enemies in the outside radius zone. Independent from circle display.",
    },
    outside_outline_mode = {
        en = "Outside Outline Mode",
    },
    outside_outline_mode_description = {
        en = "Choose when to activate outside outline highlighting based on which circles are active.",
    },
    outside_outline_disabled = {
        en = "Disabled",
    },
    outside_outline_alternate = {
        en = "Alternate Color (Always On)",
    },
    outside_outline_auto = {
        en = "Follow Auto Circle",
    },
    outside_outline_manual = {
        en = "Follow Manual Circle",
    },
    outside_outline_both = {
        en = "Follow Both Circles",
    },
    outside_outline_color = {
        en = "Outside Outline Color",
    },
    outside_outline_color_description = {
        en = "Color used for enemies that fall between the circle edge and the extended radius.",
    },
    outside_filter_mode = {
        en = "Outside Filter",
    },
    outside_filter_mode_description = {
        en = "Restrict outside-zone highlights to specific enemy categories.",
    },
    outside_filter_all = {
        en = "All Enemies",
    },
    outside_filter_elites = {
        en = "Elites Only",
    },
    outside_filter_elites_specials = {
        en = "Elites & Specials",
    },
    outside_filter_specials = {
        en = "Specials Only",
    },
    outside_filter_monsters = {
        en = "Monsters & Captains",
    },
    outside_filter_specials_elites_monsters = {
        en = "Elites/Specials/Monsters",
    },
    outside_filter_ranged = {
        en = "Ranged Threats",
    },
    outside_min_distance = {
        en = "Outside Minimum Distance",
    },
    outside_min_distance_description = {
        en = "Start outside-radius highlighting at this distance (0 = use the circle radius).",
    },
    outside_max_distance = {
        en = "Outside Maximum Distance",
    },
    outside_max_distance_description = {
        en = "Stop outside-radius highlighting once enemies exceed this distance (0 = automatic).",
    },

    -- Category colour overrides
    category_color_mode = {
        en = "Category Colour Mode",
    },
    category_color_mode_description = {
        en = "Choose whether enemies use the circle colors, one global color, or category-specific colors.",
    },
    category_color_mode_circle = {
        en = "Match Circle Colors",
    },
    category_color_mode_single = {
        en = "Single Colour",
    },
    category_color_mode_per_category = {
        en = "Per Category Colours",
    },
    category_default_color = {
        en = "Default Category Colour",
    },
    category_elite_color = {
        en = "Elite Category Colour",
    },
    category_special_color = {
        en = "Special Category Colour",
    },
    category_monster_color = {
        en = "Monster Category Colour",
    },
    category_ranged_color = {
        en = "Ranged Category Colour",
    },
    category_melee_color = {
        en = "Melee Category Colour",
    },

    -- Layer priorities
    priority_override = {
        en = "Priority: Override Layer",
    },
    priority_elite = {
        en = "Priority: Elite Layer",
    },
    priority_auto = {
        en = "Priority: Auto Circle Layer",
    },
    priority_manual = {
        en = "Priority: Manual Circle Layer",
    },
    priority_outside = {
        en = "Priority: Outside Layer",
    },

    -- Enemy-specific overrides
    enemy_color_overrides = {
        en = "Per-Enemy Colour Overrides",
    },
    enemy_color_overrides_description = {
        en = "Optional advanced input. One entry per line: breed:override=red,auto=blue,manual=green,outside=yellow. Prefix with # to add comments.",
    },

    -- Maintenance
    reset_highlights = {
        en = "Reset Active Outlines",
    },
    reset_highlights_description = {
        en = "Temporarily toggle to immediately remove all current highlights (turns itself off again).",
    },
    
    -- Outline color options
    outline_color_red = {
        en = "Red",
    },
    outline_color_green = {
        en = "Green",
    },
    outline_color_blue = {
        en = "Blue",
    },
    outline_color_yellow = {
        en = "Yellow",
    },
    outline_color_cyan = {
        en = "Cyan",
    },
    outline_color_magenta = {
        en = "Magenta",
    },
    outline_color_white = {
        en = "White",
    },
    outline_color_orange = {
        en = "Orange",
    },
    outline_color_purple = {
        en = "Purple",
    },
    outline_color_teal = {
        en = "Teal",
    },
    outline_color_lime = {
        en = "Lime",
    },
    outline_color_pink = {
        en = "Pink",
    },
    outline_color_brown = {
        en = "Brown",
    },
    outline_color_black = {
        en = "Black",
    },
    outline_color_gray = {
        en = "Gray",
    },
    outline_color_silver = {
        en = "Silver",
    },
    outline_color_disabled = {
        en = "Disabled (Never Outline)",
    },
    color_none = {
        en = "None (Use Default)",
    },

    -- Per-Enemy Color Overrides
    enemy_color_renegade_executor = {
        en = "Renegade Crusher",
    },
    enemy_color_chaos_ogryn_executor = {
        en = "Chaos Ogryn (Crusher)",
    },
    enemy_color_cultist_mutant = {
        en = "Mutant",
    },
    enemy_color_renegade_berzerker = {
        en = "Renegade Mauler",
    },
    enemy_color_cultist_berzerker = {
        en = "Dreg Mauler",
    },
    enemy_color_chaos_ogryn_bulwark = {
        en = "Bulwark",
    },
    enemy_color_renegade_gunner = {
        en = "Scab Gunner",
    },
    enemy_color_renegade_rifleman = {
        en = "Scab Shooter",
    },
    enemy_color_cultist_gunner = {
        en = "Dreg Gunner",
    },
    enemy_color_chaos_ogryn_gunner = {
        en = "Reaper",
    },
    enemy_color_cultist_flamer = {
        en = "Dreg Tox Flamer",
    },
    enemy_color_renegade_flamer = {
        en = "Scab Flamer",
    },
    enemy_color_cultist_grenadier = {
        en = "Dreg Tox Bomber",
    },
    enemy_color_renegade_grenadier = {
        en = "Scab Bomber",
    },
    enemy_color_renegade_sniper = {
        en = "Scab Sniper",
    },
    enemy_color_renegade_netgunner = {
        en = "Scab Trapper",
    },
    enemy_color_cultist_shocktrooper = {
        en = "Dreg Rager",
    },
    enemy_color_renegade_shocktrooper = {
        en = "Scab Rager",
    },
    enemy_color_cultist_assault = {
        en = "Dreg Stalker",
    },
    enemy_color_renegade_assault = {
        en = "Scab Stalker",
    },
    enemy_color_chaos_hound = {
        en = "Chaos Hound",
    },
    enemy_color_chaos_poxwalker_bomber = {
        en = "Pox Burster",
    },
    enemy_color_cultist_holy_stubber_gunner = {
        en = "Dreg Gunner (Stubber)",
    },
    enemy_color_renegade_plasma_gunner = {
        en = "Scab Plasma Gunner",
    },
    enemy_color_renegade_twin_captain = {
        en = "Scab Captain (Twin)",
    },
    enemy_color_renegade_twin_captain_two = {
        en = "Scab Captain",
    },
    enemy_color_cultist_ritualist = {
        en = "Cultist Ritualist",
    },
    enemy_color_chaos_plague_ogryn = {
        en = "Plague Ogryn",
    },
    enemy_color_chaos_plague_ogryn_sprayer = {
        en = "Bile Troll (Plague Ogryn Sprayer)",
    },
    enemy_color_chaos_spawn = {
        en = "Chaos Spawn",
    },
    enemy_color_chaos_beast_of_nurgle = {
        en = "Beast of Nurgle",
    },
    enemy_color_chaos_daemonhost = {
        en = "Daemonhost",
    },
}
