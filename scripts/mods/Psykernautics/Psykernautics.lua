local mod = get_mod("Psykernautics")
mod._enemy_override_dirty = true

local decal_path = "content/levels/training_grounds/fx/decal_aoe_indicator"
local package_path = "content/levels/training_grounds/missions/mission_tg_basic_combat_01"
local package_loaded = false

local auto_decal = nil
local auto_below_decal = nil
local auto_height_decals = {}

local manual_decal = nil
local manual_below_decal = nil
local manual_height_decals = {}

local auto_outlined_units = {}
local manual_outlined_units = {}
local override_outlined_units = {}
local elite_outlined_units = {}
local outside_outlined_units = {}

local override_outer_decal = nil
local override_inner_decal = nil
local outside_outer_decal = nil
local outside_inner_decal = nil

local DECAL_SCALE_MULTIPLIER = 2  -- Decal scale is diameter, so multiply radius by 2
local AUTO_CIRCLE_SCALE_CORRECTION = 1  -- Auto circle should match actual explosion radius (no correction needed)
local AUX_CIRCLE_TRANSPARENCY_OUTER = 35
local AUX_CIRCLE_TRANSPARENCY_INNER = 18

local LOS_SAMPLE_OFFSETS = { 1.8, 1.0, 0.3 }
local LOS_MIN_DISTANCE = 0.25
local LOS_HIT_EPSILON = 0.1
local LOS_SAMPLE_RING_RADIUS = 0.35
local LOS_SAMPLE_RING_DIAGONAL = LOS_SAMPLE_RING_RADIUS * 0.70710678
local LOS_LATERAL_SAMPLE_OFFSETS = {
    { 0, 0 },
    { LOS_SAMPLE_RING_RADIUS, 0 },
    { -LOS_SAMPLE_RING_RADIUS, 0 },
    { 0, LOS_SAMPLE_RING_RADIUS },
    { 0, -LOS_SAMPLE_RING_RADIUS },
    { LOS_SAMPLE_RING_DIAGONAL, LOS_SAMPLE_RING_DIAGONAL },
    { LOS_SAMPLE_RING_DIAGONAL, -LOS_SAMPLE_RING_DIAGONAL },
    { -LOS_SAMPLE_RING_DIAGONAL, LOS_SAMPLE_RING_DIAGONAL },
    { -LOS_SAMPLE_RING_DIAGONAL, -LOS_SAMPLE_RING_DIAGONAL },
}
local LOS_ORIGIN_HEIGHT_OFFSET = 1.6
local LOS_ORIGIN_FORWARD_OFFSET = 0.6
local LOS_VISIBILITY_STICKY_TIME = 0.35
local LOS_COLLISION_FILTER = "filter_player_character_shooting_raycast_statics"
local LOS_LAST_SEEN = {}
local WORLD_UP = Vector3(0, 0, 1)

local ENEMY_COLOR_BREEDS = {
    "renegade_executor",
    "chaos_ogryn_executor",
    "cultist_mutant",
    "renegade_berzerker",
    "cultist_berzerker",
    "chaos_ogryn_bulwark",
    "renegade_gunner",
    "cultist_gunner",
    "chaos_ogryn_gunner",
    "renegade_shocktrooper",
    "cultist_shocktrooper",
    "renegade_rifleman",
    "renegade_sniper",
    "renegade_netgunner", -- Trapper
    "renegade_assault",
    "cultist_assault",
    "chaos_hound",
    "chaos_poxwalker_bomber",
    "cultist_flamer",
    "renegade_flamer",
    "renegade_plasma_gunner",
    "cultist_grenadier",
    "renegade_grenadier",
    "cultist_holy_stubber_gunner", -- Plasma gunner
    "renegade_twin_captain",
    "renegade_twin_captain_two",
    "cultist_ritualist",
    "chaos_plague_ogryn",
    "chaos_plague_ogryn_sprayer", -- Bile Troll
    "chaos_spawn",
    "chaos_beast_of_nurgle",
    "chaos_daemonhost",
}

local OUTLINE_COLOR_TEMPLATES = {
    red = { color = {1, 0, 0}, priority = 4 },
    green = { color = {0, 1, 0}, priority = 4 },
    blue = { color = {0, 0, 1}, priority = 4 },
    yellow = { color = {1, 1, 0}, priority = 4 },
    cyan = { color = {0, 1, 1}, priority = 4 },
    magenta = { color = {1, 0, 1}, priority = 4 },
    white = { color = {1, 1, 1}, priority = 4 },
    orange = { color = {1, 0.5, 0}, priority = 4 },
    purple = { color = {0.5, 0, 1}, priority = 4 },
    teal = { color = {0, 0.75, 0.75}, priority = 4 },
    lime = { color = {0.7, 1, 0}, priority = 4 },
    pink = { color = {1, 0.4, 0.7}, priority = 4 },
    brown = { color = {0.6, 0.3, 0.1}, priority = 4 },
    black = { color = {0, 0, 0}, priority = 4 },
    gray = { color = {0.6, 0.6, 0.6}, priority = 4 },
    silver = { color = {0.82, 0.82, 0.86}, priority = 4 },
}

local EMPTY_TABLE = {}

local ENEMY_OVERRIDE_SOURCE = nil
local ENEMY_OVERRIDE_CACHE = {}

local VALID_OUTSIDE_MODES = {
    disabled = true,
    alternate = true,
    auto = true,
    manual = true,
    both = true,
}

local VALID_ELITE_COLOR_SOURCES = {
    circle = true,
    single = true,
    per_circle = true,
}

local VALID_CATEGORY_COLOR_MODES = {
    circle = true,
    single = true,
    per_category = true,
}

local VALID_HIGHLIGHT_FILTER_MODES = {
    elites_only = true,
    specials_only = true,
    elites_or_specials = true,
    elites_specials_monsters = true,
    all = true,
    custom = true,
}

local VALID_OUTSIDE_FILTER_MODES = {
    all = true,
    elites = true,
    elites_specials = true,
    specials = true,
    monsters = true,
    specials_elites_monsters = true,
    ranged = true,
}

local OUTSIDE_RANGED_BREEDS = {
    renegade_assault = true,
    cultist_assault = true,
    renegade_gunner = true,
    cultist_gunner = true,
    chaos_ogryn_gunner = true,
    chaos_ogryn_reaper = true,
    renegade_reaper = true,
    renegade_shocktrooper = true,
    cultist_shocktrooper = true,
    renegade_shotgunner = true,
    cultist_shotgunner = true,
    renegade_rifleman = true,
    renegade_sniper = true,
    renegade_sharpshooter = true,
    cultist_sharpshooter = true,
    cultist_holy_stubber_gunner = true,
    renegade_plasma_gunner = true,
    renegade_flamer = true,
    cultist_flamer = true,
}

local function sanitize_color(color_name, fallback)
    if color_name and OUTLINE_COLOR_TEMPLATES[color_name] then
        return color_name
    end
    return fallback
end

local function normalize_vector(vector)
    local length = Vector3.length(vector)
    if length > 0 then
        return vector / length
    end
    return Vector3.zero()
end

local function scale_vector(vector, scalar)
    return Vector3(vector.x * scalar, vector.y * scalar, vector.z * scalar)
end

local function get_gameplay_time()
    local time_manager = Managers.time
    if time_manager then
        local success, value = pcall(time_manager.time, time_manager, "gameplay")
        if success and value then
            return value
        end
    end

    if Application and Application.time_since_launch then
        return Application.time_since_launch()
    end

    return nil
end

local function clamp(value, min_value, max_value)
    if value < min_value then
        return min_value
    elseif value > max_value then
        return max_value
    end
    return value
end

local function clone_color(color)
    return { color[1], color[2], color[3] }
end

local function shallow_clone_table(source)
    if not source then
        return {}
    end

    local copy = {}

    for key, value in pairs(source) do
        if type(value) == "table" then
            local nested = {}
            for nested_key, nested_value in pairs(value) do
                nested[nested_key] = nested_value
            end
            copy[key] = nested
        else
            copy[key] = value
        end
    end

    return copy
end

local function apply_outline_templates(settings)
    local extension_settings = settings and settings.MinionOutlineExtension
    if not extension_settings then
        return
    end

    local material_layers = {
        "minion_outline",
        "minion_outline_reversed_depth",
    }

    local fallback_template = extension_settings.default or extension_settings.friendlies or extension_settings.warp_charge
    local fallback_visibility_check = nil

    if fallback_template then
        fallback_visibility_check = fallback_template.visibility_check
    end

    for name, template in pairs(OUTLINE_COLOR_TEMPLATES) do
        local existing = extension_settings[name]
        local color = clone_color(template.color)

        if existing then
            existing.color = color
            existing.priority = existing.priority or template.priority
            existing.material_layers = existing.material_layers or material_layers
            if not existing.visibility_check then
                existing.visibility_check = fallback_visibility_check or function()
                    return true
                end
            end
        else
            local new_template = {}

            if fallback_template then
                new_template = shallow_clone_table(fallback_template)
            end

            new_template.priority = new_template.priority or template.priority
            if not new_template.priority then
                new_template.priority = 4
            end

            new_template.visibility_check = new_template.visibility_check or fallback_visibility_check or function()
                return true
            end

            if not new_template.material_layers or type(new_template.material_layers) ~= "table" then
                new_template.material_layers = material_layers
            end

            new_template.color = color

            extension_settings[name] = new_template
        end
    end
end

-- Gas clouds / smoke set global outline visibility to false (in_toxic_gas
-- buff start_func); swallow all hide requests so outlines persist. Cinematic
-- hiding is handled separately in OutlineSystem._check_global_visibility and
-- is unaffected by this hook.
mod:hook(CLASS.OutlineSystem, "set_global_visibility", function(func, self, visible)
    if not visible then
        return
    end
    func(self, visible)
end)

mod:hook_require("scripts/settings/outline/outline_settings", function(settings)
    apply_outline_templates(settings)
end)

do
    local ok, outline_settings = pcall(require, "scripts/settings/outline/outline_settings")
    if ok and outline_settings then
        apply_outline_templates(outline_settings)
    end
end

local function radius_to_decal_scale(radius)
    return radius * DECAL_SCALE_MULTIPLIER
end

local function enable_auto_circle()
    return mod:get("enable_auto_circle") or false
end

local function get_auto_size_multiplier()
    return mod:get("auto_size_multiplier") or 1
end

local function get_auto_transparency()
    return mod:get("auto_transparency") or 50
end

local function get_auto_circle_color()
    return sanitize_color(mod:get("auto_circle_color"), "red")
end

local function get_auto_peril_threshold()
    return mod:get("auto_peril_threshold") or 0
end

local function show_radius_debug()
    return mod:get("show_radius_debug") or false
end

local function enable_manual_circle()
    return mod:get("enable_manual_circle") or false
end

local function get_manual_radius()
    return mod:get("manual_radius") or 6
end

local function get_manual_size_multiplier()
    return mod:get("manual_size_multiplier") or 1
end

local function get_manual_transparency()
    return mod:get("manual_transparency") or 50
end

local function get_manual_circle_color()
    return sanitize_color(mod:get("manual_circle_color"), "green")
end

local function get_manual_peril_threshold()
    return mod:get("manual_peril_threshold") or 0
end

local function enable_override_outline()
    return mod:get("enable_override_outline") or false
end

local function get_override_outline_color()
    return sanitize_color(mod:get("override_outline_color"), "white")
end

local function get_override_transparency()
    return mod:get("override_transparency") or 50
end

local function get_override_min_distance()
    local value = mod:get("override_min_distance") or 0
    return clamp(value, 0, 100)
end

local function get_override_max_distance()
    local value = mod:get("override_max_distance") or 0
    return clamp(value, 0, 100)
end

local function is_elite_outlines_enabled()
    return mod:get("enable_elite_outlines") ~= false
end

local function get_elite_color_source()
    local source = mod:get("elite_color_source") or "circle"
    if not VALID_ELITE_COLOR_SOURCES[source] then
        source = "circle"
    end
    return source
end

local function get_elite_zone_color(zone, fallback)
    if not is_elite_outlines_enabled() then
        return nil
    end

    local source = get_elite_color_source()
    if source == "circle" then
        return fallback
    elseif source == "single" then
        return sanitize_color(mod:get("elite_outline_color"), fallback)
    elseif source == "per_circle" then
        local keys = {
            override = "elite_override_color",
            auto = "elite_auto_color",
            manual = "elite_manual_color",
            outside = "elite_outside_color",
        }
        local setting_id = keys[zone]
        if setting_id then
            return sanitize_color(mod:get(setting_id), fallback)
        end
    end

    return fallback
end

local function get_highlight_filter_mode()
    local mode = mod:get("highlight_filter_mode") or "all"
    if not VALID_HIGHLIGHT_FILTER_MODES[mode] then
        mode = "all"
    end
    return mode
end

local function get_outside_outline_mode()
    local mode = mod:get("outside_outline_mode") or "disabled"
    if not VALID_OUTSIDE_MODES[mode] then
        mode = "disabled"
    end
    return mode
end

local function get_outside_outline_color()
    return sanitize_color(mod:get("outside_outline_color"), "purple")
end

local function get_outside_circle_color()
    return sanitize_color(mod:get("outside_circle_color"), "purple")
end

local function get_outside_transparency()
    return mod:get("outside_transparency") or 50
end

local function get_outside_filter_mode()
    local mode = mod:get("outside_filter_mode") or "all"
    if not VALID_OUTSIDE_FILTER_MODES[mode] then
        mode = "all"
    end
    return mode
end

local function passes_outside_filter(info, mode)
    if not info then
        return false
    end

    local tags = info.tags or EMPTY_TABLE

    if mode == "all" then
        return true
    elseif mode == "elites" then
        return tags.elite == true
    elseif mode == "elites_specials" then
        return tags.elite == true or tags.special == true
    elseif mode == "specials" then
        return tags.special == true
    elseif mode == "monsters" then
        return tags.monster == true or tags.captain == true
    elseif mode == "specials_elites_monsters" then
        return tags.elite == true or tags.special == true or tags.monster == true or tags.captain == true
    elseif mode == "ranged" then
        return OUTSIDE_RANGED_BREEDS[info.breed_name or ""] == true
    end

    return true
end

local function get_max_outline_entities()
    local value = tonumber(mod:get("max_outline_entities")) or 0
    if value < 0 then
        value = 0
    end
    return math.floor(value)
end

local function get_outline_limit_scale()
    local value = tonumber(mod:get("outline_limit_scale")) or 1
    if value < 0 then
        value = 0
    end
    return value
end

local function get_outline_limit()
    local max_entities = get_max_outline_entities()
    if max_entities <= 0 then
        return nil
    end

    local scale = get_outline_limit_scale()
    local limit = math.floor(max_entities * scale + 0.5)

    if limit < 0 then
        limit = 0
    end

    return limit
end

local function require_line_of_sight()
    return mod:get("require_line_of_sight") == true
end

local function has_line_of_sight(player_unit, target_unit)
    local success, result = pcall(function()
        if not player_unit or not target_unit then
            return true
        end

        if not ALIVE[player_unit] or not ALIVE[target_unit] then
            LOS_LAST_SEEN[target_unit] = nil
            return true
        end

        local physics_world = mod._physics_world
        if not physics_world then
            local world = mod._world
            if world then
                physics_world = World.physics_world(world) or World.get_data(world, "physics_world")
                mod._physics_world = physics_world
            end
        end

        if not physics_world then
            return true
        end

        local game_time = get_gameplay_time()
        local last_seen_time = game_time and LOS_LAST_SEEN[target_unit] or nil
        local sticky_visible = false
        if game_time and last_seen_time and (game_time - last_seen_time) <= LOS_VISIBILITY_STICKY_TIME then
            sticky_visible = true
        end

        local player_pos = POSITION_LOOKUP[player_unit] or Unit.world_position(player_unit, 1)
        local target_pos = POSITION_LOOKUP[target_unit] or Unit.world_position(target_unit, 1)

        if not player_pos or not target_pos then
            return true
        end

        local forward = get_player_forward_vector(player_unit)
        if Vector3.length(forward) < 0.001 then
            forward = Vector3(0, 1, 0)
        end
        forward = normalize_vector(forward)

        local first_person_extension = ScriptUnit.has_extension(player_unit, "first_person_system")
        local first_person_unit = nil
        local origin = Vector3(player_pos.x, player_pos.y, player_pos.z + LOS_ORIGIN_HEIGHT_OFFSET)

        if first_person_extension and first_person_extension.get_first_person_unit then
            local success_fp, fp_unit = pcall(first_person_extension.get_first_person_unit, first_person_extension)
            if success_fp and fp_unit and ALIVE[fp_unit] then
                first_person_unit = fp_unit
                local fp_pos = POSITION_LOOKUP[fp_unit] or Unit.world_position(fp_unit, 1)
                if fp_pos then
                    origin = Vector3(fp_pos.x, fp_pos.y, fp_pos.z)
                end
            end
        end

        origin = origin + scale_vector(forward, LOS_ORIGIN_FORWARD_OFFSET)

        local right = normalize_vector(Vector3.cross(forward, WORLD_UP))
        if Vector3.length(right) < 0.001 then
            right = Vector3(1, 0, 0)
        end
        right = normalize_vector(right)

        local plane_up = normalize_vector(Vector3.cross(right, forward))
        if Vector3.length(plane_up) < 0.001 then
            plane_up = WORLD_UP
        end
        plane_up = normalize_vector(plane_up)

        local target_vector = target_pos - origin
        local target_distance = Vector3.length(target_vector)
        if target_distance <= LOS_MIN_DISTANCE then
            return true
        end

        local function is_path_clear(sample_position)
            local direction = sample_position - origin
            local distance = Vector3.length(direction)

            if distance <= LOS_MIN_DISTANCE then
                return true
            end

            direction = direction / distance

            local hit, _, hit_distance, _, hit_actor = PhysicsWorld.raycast(
                physics_world,
                origin,
                direction,
                distance,
                "closest",
                "collision_filter", LOS_COLLISION_FILTER
            )

            if not hit then
                return true
            end

            local hit_unit = hit_actor and Actor.unit(hit_actor)
            if hit_unit == target_unit then
                return true
            end

            if hit_unit == player_unit or (first_person_unit and hit_unit == first_person_unit) then
                return true
            end

            if not hit_distance or hit_distance >= (distance - LOS_HIT_EPSILON) then
                return true
            end

            return false
        end

        local visible = false

        for i = 1, #LOS_SAMPLE_OFFSETS do
            local height_offset = LOS_SAMPLE_OFFSETS[i]
            local sample = Vector3(target_pos.x, target_pos.y, target_pos.z + height_offset)

            if is_path_clear(sample) then
                visible = true
                break
            end
        end

        local lateral_success = 0
        local lateral_needed = 2

        local lateral_distance_limit = 15

        if not visible and target_distance <= lateral_distance_limit then
            for i = 1, #LOS_SAMPLE_OFFSETS do
                local height_offset = LOS_SAMPLE_OFFSETS[i]
                local base_sample = Vector3(target_pos.x, target_pos.y, target_pos.z + height_offset)

                for j = 2, #LOS_LATERAL_SAMPLE_OFFSETS do
                    local lateral = LOS_LATERAL_SAMPLE_OFFSETS[j]
                    local sample = base_sample

                    if lateral[1] ~= 0 then
                        sample = sample + scale_vector(right, lateral[1])
                    end

                    if lateral[2] ~= 0 then
                        sample = sample + scale_vector(plane_up, lateral[2])
                    end

                    if is_path_clear(sample) then
                        lateral_success = lateral_success + 1
                        if lateral_success >= lateral_needed then
                            visible = true
                            break
                        end
                    end
                end

                if visible then
                    break
                end
            end
        end

        if visible then
            if game_time then
                LOS_LAST_SEEN[target_unit] = game_time
            else
                LOS_LAST_SEEN[target_unit] = nil
            end
            return true
        end

        if sticky_visible then
            return true
        end

        LOS_LAST_SEEN[target_unit] = nil
        return false
    end)

    if not success then
        if show_radius_debug() then
            mod:echo("LOS ERROR: " .. tostring(result) .. " - defaulting to VISIBLE")
        end
        return true
    end

    return result
end

local function enable_outside_circle()
    return mod:get("enable_outside_circle") or false
end
 
local function get_outside_min_distance()
    local value = mod:get("outside_min_distance") or 0
    return clamp(value, 0, 100)
end

local function get_outside_max_distance()
    local value = mod:get("outside_max_distance") or 0
    return clamp(value, 0, 100)
end

local function get_category_color_mode()
    local mode = mod:get("category_color_mode") or "circle"
    if not VALID_CATEGORY_COLOR_MODES[mode] then
        mode = "circle"
    end
    return mode
end

local function get_category_color(tags, category_settings)
    tags = tags or EMPTY_TABLE

    if not category_settings then
        category_settings = {
            mode = get_category_color_mode(),
            default = sanitize_color(mod:get("category_default_color"), nil),
            elite = sanitize_color(mod:get("category_elite_color"), nil),
            special = sanitize_color(mod:get("category_special_color"), nil),
            monster = sanitize_color(mod:get("category_monster_color"), nil),
            ranged = sanitize_color(mod:get("category_ranged_color"), nil),
            melee = sanitize_color(mod:get("category_melee_color"), nil),
        }
    end

    local mode = category_settings.mode
    if mode == "circle" then
        return nil
    end

    if mode == "single" then
        return category_settings.default
    end

    local is_ranged = tags.ranged or tags.ranged_unit
    local is_melee = tags.melee or tags.close_combat

    -- per-category
    if tags.elite and category_settings.elite then
        return category_settings.elite
    end

    if tags.special and category_settings.special then
        return category_settings.special
    end

    if tags.monster and category_settings.monster then
        return category_settings.monster
    end

    if is_ranged and category_settings.ranged then
        return category_settings.ranged
    end

    if is_melee and category_settings.melee then
        return category_settings.melee
    end

    return category_settings.default
end

local function resolve_unit_color(zone, base_color, info, color_settings)
    local per_enemy = info.enemy_colors
    if per_enemy then
        local zone_color = per_enemy[zone] or per_enemy.all
        if zone_color then
            return sanitize_color(zone_color, base_color)
        end
    end

    local color = base_color

    local elite_settings = color_settings and color_settings.elite
    if info.is_elite and elite_settings and elite_settings.enabled then
        if elite_settings.source == "single" then
            color = sanitize_color(elite_settings.single, base_color)
        elseif elite_settings.source == "per_circle" then
            color = sanitize_color(elite_settings.per_zone[zone], base_color)
        end
    end
    
    -- Only apply category colors when they exist and elite highlighting didn't override
    -- Category colors are only set when category_color_mode is NOT "circle"
    if info.category_color and (not info.is_elite or not (elite_settings and elite_settings.enabled)) then
        color = info.category_color
    end

    return sanitize_color(color, base_color)
end

local function get_layer_priority(layer_name, default_priority)
    local value = tonumber(mod:get(string.format("priority_%s", layer_name))) or default_priority
    return clamp(value, 1, 5)
end

local function should_include_unit(tags, filter_settings)
    tags = tags or EMPTY_TABLE

    if not filter_settings then
        filter_settings = {
            mode = get_highlight_filter_mode(),
            flags = {
                elites = mod:get("filter_include_elites") or false,
                specials = mod:get("filter_include_specials") or false,
                monsters = mod:get("filter_include_monsters") or false,
                ranged = mod:get("filter_include_ranged") or false,
                melee = mod:get("filter_include_melee") or false,
                other = mod:get("filter_include_other") ~= false,
            },
        }
    end

    local is_ranged = tags.ranged or tags.ranged_unit
    local is_melee = tags.melee or tags.close_combat

    local mode = filter_settings.mode

    if mode == "all" then
        return true
    elseif mode == "elites_only" then
        return tags.elite or false
    elseif mode == "specials_only" then
        return tags.special or false
    elseif mode == "elites_or_specials" then
        return (tags.elite or tags.special) or false
    elseif mode == "elites_specials_monsters" then
        return (tags.elite or tags.special or tags.monster) or false
    elseif mode == "custom" then
        local flags = filter_settings.flags or EMPTY_TABLE
        local include = false
        if flags.elites and tags.elite then
            include = true
        end
        if flags.specials and tags.special then
            include = true
        end
        if flags.monsters and tags.monster then
            include = true
        end
        if flags.ranged and is_ranged then
            include = true
        end
        if flags.melee and is_melee then
            include = true
        end
        if flags.other and not include then
            include = not (tags.elite or tags.special or tags.monster)
        end
        return include
    end

    return true
end

local function get_enemy_color_overrides()
    -- Check if per-enemy colors are enabled globally
    local is_enabled = mod:get("enable_per_enemy_colors") or false
    
    -- Check if elite color source is set to "per_enemy" (bypass mode)
    local elite_color_source = mod:get("elite_color_source") or "per_circle"
    local bypass_enabled = (elite_color_source == "per_enemy")
    
    -- If not enabled and not bypassed, return empty
    if not is_enabled and not bypass_enabled then
        ENEMY_OVERRIDE_CACHE = {}
        mod._enemy_override_dirty = false
        return ENEMY_OVERRIDE_CACHE
    end

    if not mod._enemy_override_dirty and ENEMY_OVERRIDE_CACHE then
        return ENEMY_OVERRIDE_CACHE
    end
    
    -- Build overrides from dropdown settings
    local overrides = {}
    for _, breed_name in ipairs(ENEMY_COLOR_BREEDS) do
        local setting_key = "enemy_color_" .. breed_name
        local color_value = mod:get(setting_key)

        if color_value == "disabled" then
            overrides[breed_name] = { disabled = true }
        elseif color_value and color_value ~= "none" then
            local color = sanitize_color(color_value, nil)
            if color then
                overrides[breed_name] = {
                    colors = {
                        override = color,
                        auto = color,
                        manual = color,
                        outside = color,
                        all = color,
                    },
                }
            end
        end
    end
    
    ENEMY_OVERRIDE_CACHE = overrides
    mod._enemy_override_dirty = false
    return overrides
end

local function get_player_forward_vector(player_unit)
    local first_person_extension = ScriptUnit.has_extension(player_unit, "first_person_system")
    if first_person_extension and first_person_extension.get_first_person_unit then
        local success, fp_unit = pcall(first_person_extension.get_first_person_unit, first_person_extension)
        if success and fp_unit then
            return normalize_vector(Quaternion.forward(Unit.world_rotation(fp_unit, 1)))
        end
    end

    return normalize_vector(Quaternion.forward(Unit.world_rotation(player_unit, 1)))
end

local function get_direction_filter_settings()
    local mode = mod:get("highlight_direction_mode") or "full"
    if mode ~= "half" and mode ~= "viewport" then
        mode = "full"
    end

    local angle = clamp(mod:get("highlight_viewport_angle") or 90, 30, 180)
    local cosine = math.cos(math.rad(angle) * 0.5)

    return mode, cosine
end

local function use_height_projection()
    return mod:get("height_projection") or false
end

local function get_auto_height_count()
    return mod:get("auto_height_count") or 3
end

local function get_manual_height_count()
    return mod:get("manual_height_count") or 3
end

local function enable_auto_outline()
    return mod:get("enable_auto_outline") or false
end

local function get_auto_outline_color()
    return sanitize_color(mod:get("auto_outline_color"), "red")
end

local function enable_manual_outline()
    return mod:get("enable_manual_outline") or false
end

local function get_manual_outline_color()
    return sanitize_color(mod:get("manual_outline_color"), "green")
end

local function get_explosion_radius()
    local base_radius = 10
    
    local player_manager = Managers and Managers.player
    if not player_manager then
        return base_radius / 2  -- Convert diameter to radius
    end
    
    local player = player_manager:local_player_safe(1)
    if not player or not player.player_unit then
        return base_radius / 2  -- Convert diameter to radius
    end
    
    local player_unit = player.player_unit
    local buff_extension = ScriptUnit.has_extension(player_unit, "buff_system")
    
    if buff_extension then
        local stat_buffs = buff_extension:stat_buffs()
        local additive = stat_buffs.overheat_explosion_radius or 0
        local multiplier = stat_buffs.overheat_explosion_radius_multiplier or 1
        local modifier = stat_buffs.overheat_explosion_radius_modifier or 0

        local final_diameter = (base_radius + additive) * multiplier * (1 + modifier)
        local final_radius = final_diameter / 2  -- Convert diameter to radius

        if show_radius_debug() then
            mod:echo(string.format(
                "Auto radius: %.2fm (diameter %.2fm, base %dm, +%.2f additive, x%.2f multiplier, +%.0f%% modifier)",
                final_radius, final_diameter, base_radius, additive, multiplier, modifier * 100
            ))
        end

        return final_radius
    end
    
    if show_radius_debug() then
        mod:echo("Auto radius: " .. (base_radius / 2) .. "m (no buff extension)")
    end
    return base_radius / 2  -- Convert diameter to radius
end

local function get_current_peril()
    local player_manager = Managers and Managers.player
    if not player_manager then
        return 0
    end
    
    local player = player_manager:local_player_safe(1)
    if not player then
        return 0
    end
    
    local player_unit = player.player_unit
    if not player_unit then
        return 0
    end
    
    local unit_data_extension = ScriptUnit.has_extension(player_unit, "unit_data_system")
    if not unit_data_extension then
        return 0
    end
    
    local warp_charge_component = unit_data_extension:read_component("warp_charge")
    if not warp_charge_component then
        return 0
    end
    
    local current_percentage = warp_charge_component.current_percentage
    if not current_percentage then
        return 0
    end
    
    return current_percentage * 100
end

local function get_color_rgb(color_name)
    local colors = {
        red = {1, 0, 0},
        green = {0, 1, 0},
        blue = {0, 0, 1},
        yellow = {1, 1, 0},
        cyan = {0, 1, 1},
        magenta = {1, 0, 1},
        white = {1, 1, 1},
        orange = {1, 0.5, 0},
        purple = {0.5, 0, 1},
        teal = {0, 0.75, 0.75},
        lime = {0.7, 1, 0},
        pink = {1, 0.4, 0.7},
        brown = {0.6, 0.3, 0.1},
        black = {0, 0, 0},
        gray = {0.6, 0.6, 0.6},
        silver = {0.82, 0.82, 0.86},
    }
    return colors[color_name] or {1, 0, 0}
end

local function get_unit_breed(unit)
    if not ALIVE[unit] then
        return nil
    end

    local breed = Unit.get_data(unit, "breed")
    if breed then
        return breed
    end

    local unit_data_extension = ScriptUnit.has_extension(unit, "unit_data_system")
    if unit_data_extension and unit_data_extension.breed then
        local success, unit_breed = pcall(unit_data_extension.breed, unit_data_extension)
        if success then
            return unit_breed
        end
    end

    return nil
end

local function is_elite_unit(unit)
    local breed = get_unit_breed(unit)
    if not breed then
        return false
    end

    local tags = breed.tags
    if not tags then
        return false
    end

    return tags.elite or tags.special or tags.monster or false
end

local function get_outline_system()
    return Managers.state.extension and Managers.state.extension:system("outline_system")
end

local function find_enemies_in_radius(center, radius)
    local side_system = Managers.state.extension and Managers.state.extension:system("side_system")
    if not side_system then
        if show_radius_debug() then
            mod:echo("Outline debug: side_system not available")
        end
        return {}, {}, {}, {}, {}, 0
    end
    
    local player_side = side_system:get_side_from_name("heroes")
    if not player_side then
        if show_radius_debug() then
            mod:echo("Outline debug: player_side not found")
        end
        return {}, {}, {}, {}, {}, 0
    end
    
    local enemy_units_list = player_side:relation_units("enemy")
    local enemies = {}
    local distances = {}
    local elite_units = {}
    local unit_tags = {}
    local unit_breeds = {}
    local count = 0
    
    for i = 1, #enemy_units_list do
        local unit = enemy_units_list[i]
        if ALIVE[unit] then
            local pos = POSITION_LOOKUP[unit] or Unit.local_position(unit, 1)
            if pos then
                local distance = Vector3.distance(center, pos)
                if distance <= radius then
                    enemies[unit] = true
                    distances[unit] = distance
                    if is_elite_unit(unit) then
                        elite_units[unit] = true
                    end
                    local breed = get_unit_breed(unit)
                    unit_tags[unit] = (breed and breed.tags) or EMPTY_TABLE
                    unit_breeds[unit] = breed
                    count = count + 1
                end
            end
        end
    end
    
    return enemies, distances, elite_units, unit_tags, unit_breeds, count
end

local function remove_outline_safe(outline_system, unit, color_name)
    if not outline_system or not ALIVE[unit] then
        return
    end

    if type(color_name) == "string" then
        outline_system:remove_outline(unit, color_name, false)
    else
        for name, _ in pairs(OUTLINE_COLOR_TEMPLATES) do
            outline_system:remove_outline(unit, name, false)
        end
    end
end

local function clear_outlines(outlined_units)
    local outline_system = get_outline_system()

    for unit, color_name in pairs(outlined_units) do
        remove_outline_safe(outline_system, unit, color_name)
        outlined_units[unit] = nil
    end
end

local function reset_all_outlines()
    reset_all_outlines()
end

local function sync_outline_layer(outlined_units, desired_units)
    local outline_system = get_outline_system()

    if not outline_system then
        for unit, _ in pairs(outlined_units) do
            outlined_units[unit] = nil
        end
        return
    end

    for unit, current_color in pairs(outlined_units) do
        local desired_color = desired_units[unit]
        if not desired_color or not ALIVE[unit] then
            remove_outline_safe(outline_system, unit, current_color)
            outlined_units[unit] = nil
        end
    end

    for unit, desired_color in pairs(desired_units) do
        if ALIVE[unit] then
            local current_color = outlined_units[unit]
            if current_color ~= desired_color then
                remove_outline_safe(outline_system, unit, current_color)
                outline_system:add_outline(unit, desired_color, false)
                outlined_units[unit] = desired_color
            end
        end
    end
end

mod.on_enabled = function()
    -- Mod initialization - silently load resources
    mod._enemy_override_dirty = true
    package_loaded = false
    
    if Managers.package then
        if Managers.package:has_loaded(package_path) then
            package_loaded = true
        else
            Managers.package:load(package_path, "Psykernautics", function()
                package_loaded = true
            end)
        end
    end
end

local function spawn_or_update_circle(decal, world, position, scale, color_name, transparency)
    local rgb = get_color_rgb(color_name)
    local colour = Quaternion.identity()
    Quaternion.set_xyzw(colour, rgb[1], rgb[2], rgb[3], 0)
    
    if not decal or not Unit.is_valid(decal) then
        decal = World.spawn_unit(world, decal_path, Vector3.zero(), Quaternion.identity())
    end
    
    Unit.set_local_scale(decal, 1, Vector3(scale, scale, 1))
    Unit.set_vector4_for_material(decal, "projector", "particle_color", colour, true)
    Unit.set_scalar_for_material(decal, "projector", "color_multiplier", transparency / 100)
    Unit.set_local_position(decal, 1, position)
    
    return decal
end

local function destroy_circle(decal, world)
    if decal and Unit.is_valid(decal) then
        World.destroy_unit(world, decal)
    end
    return nil
end

local function update_auto_circle(world, player_pos, use_height, current_peril)
    if not enable_auto_circle() then
        auto_decal = destroy_circle(auto_decal, world)
        auto_below_decal = destroy_circle(auto_below_decal, world)
        for i = 1, #auto_height_decals do
            auto_height_decals[i] = destroy_circle(auto_height_decals[i], world)
        end
        auto_height_decals = {}
        return 0
    end
    
    local auto_threshold = get_auto_peril_threshold()
    if current_peril < auto_threshold then
        auto_decal = destroy_circle(auto_decal, world)
        auto_below_decal = destroy_circle(auto_below_decal, world)
        for i = 1, #auto_height_decals do
            auto_height_decals[i] = destroy_circle(auto_height_decals[i], world)
        end
        auto_height_decals = {}
        return 0
    end
    
    local multiplier = get_auto_size_multiplier()
    local base_radius = get_explosion_radius()
    local radius = base_radius * multiplier
    local scale = radius_to_decal_scale(radius * AUTO_CIRCLE_SCALE_CORRECTION)
    
    local color = get_auto_circle_color()
    local transparency = get_auto_transparency()
    
    auto_decal = spawn_or_update_circle(auto_decal, world, player_pos, scale, color, transparency)
    
    local below_pos = player_pos + Vector3(0, 0, -1)
    auto_below_decal = spawn_or_update_circle(auto_below_decal, world, below_pos, scale, color, transparency)
    
    if use_height then
        local height_count = get_auto_height_count()
        for i = 1, height_count do
            local height_pos = player_pos + Vector3(0, 0, i)
            auto_height_decals[i] = spawn_or_update_circle(auto_height_decals[i], world, height_pos, scale, color, transparency)
        end
        
        for i = height_count + 1, #auto_height_decals do
            auto_height_decals[i] = destroy_circle(auto_height_decals[i], world)
            auto_height_decals[i] = nil
        end
    else
        for i = 1, #auto_height_decals do
            auto_height_decals[i] = destroy_circle(auto_height_decals[i], world)
        end
        auto_height_decals = {}
    end

    return radius  -- Return actual radius for outline distance checks
end

local function update_manual_circle(world, player_pos, use_height, current_peril)
    if not enable_manual_circle() then
        manual_decal = destroy_circle(manual_decal, world)
        manual_below_decal = destroy_circle(manual_below_decal, world)
        for i = 1, #manual_height_decals do
            manual_height_decals[i] = destroy_circle(manual_height_decals[i], world)
        end
        manual_height_decals = {}
        return 0
    end
    
    local manual_threshold = get_manual_peril_threshold()
    if current_peril < manual_threshold then
        manual_decal = destroy_circle(manual_decal, world)
        manual_below_decal = destroy_circle(manual_below_decal, world)
        for i = 1, #manual_height_decals do
            manual_height_decals[i] = destroy_circle(manual_height_decals[i], world)
        end
        manual_height_decals = {}
        return 0
    end
    
    local multiplier = get_manual_size_multiplier()
    local base_radius = get_manual_radius()
    local radius = base_radius * multiplier
    local scale = radius_to_decal_scale(radius)
    
    local color = get_manual_circle_color()
    local transparency = get_manual_transparency()
    
    manual_decal = spawn_or_update_circle(manual_decal, world, player_pos, scale, color, transparency)
    
    local below_pos = player_pos + Vector3(0, 0, -1)
    manual_below_decal = spawn_or_update_circle(manual_below_decal, world, below_pos, scale, color, transparency)
    
    if use_height then
        local height_count = get_manual_height_count()
        for i = 1, height_count do
            local height_pos = player_pos + Vector3(0, 0, i)
            manual_height_decals[i] = spawn_or_update_circle(manual_height_decals[i], world, height_pos, scale, color, transparency)
        end
        
        for i = height_count + 1, #manual_height_decals do
            manual_height_decals[i] = destroy_circle(manual_height_decals[i], world)
            manual_height_decals[i] = nil
        end
    else
        for i = 1, #manual_height_decals do
            manual_height_decals[i] = destroy_circle(manual_height_decals[i], world)
        end
        manual_height_decals = {}
    end

    return radius
end

local function update_override_circles(world, player_pos, enabled, color, min_distance, max_distance, transparency)
    if not world then
        return
    end

    if not enabled or not color or not max_distance or max_distance <= 0 then
        override_outer_decal = destroy_circle(override_outer_decal, world)
        override_inner_decal = destroy_circle(override_inner_decal, world)
        return
    end

    -- spawn_or_update_circle expects raw transparency (0-100), it divides by 100 internally
    local outer_transparency = transparency or 50
    local inner_transparency = math.max(0, outer_transparency - 20)  -- 20% more transparent for inner

    override_outer_decal = spawn_or_update_circle(
        override_outer_decal,
        world,
        player_pos,
        radius_to_decal_scale(max_distance),
        color,
        outer_transparency
    )

    if min_distance and min_distance > 0 and min_distance < max_distance then
        override_inner_decal = spawn_or_update_circle(
            override_inner_decal,
            world,
            player_pos,
            radius_to_decal_scale(min_distance),
            color,
            inner_transparency
        )
    else
        override_inner_decal = destroy_circle(override_inner_decal, world)
    end
end

local function update_outside_circles(world, player_pos, enabled, color, min_distance, max_distance, transparency)
    if not world then
        if show_radius_debug() then
            mod:echo("UPDATE_OUTSIDE: No world!")
        end
        return
    end

    if not enabled or not color or not max_distance or max_distance <= 0 then
        if show_radius_debug() then
            mod:echo(string.format("UPDATE_OUTSIDE: Destroying circles - enabled=%s, color=%s, max_dist=%s", tostring(enabled), tostring(color), tostring(max_distance)))
        end
        outside_outer_decal = destroy_circle(outside_outer_decal, world)
        outside_inner_decal = destroy_circle(outside_inner_decal, world)
        return
    end

    -- spawn_or_update_circle expects raw transparency (0-100), it divides by 100 internally
    local outer_transparency = transparency or 50
    local inner_transparency = math.max(0, outer_transparency - 20)  -- 20% more transparent for inner

    if show_radius_debug() then
        mod:echo(string.format("UPDATE_OUTSIDE: Creating outer circle - radius=%.2fm, color=%s, transparency=%d%%", max_distance, tostring(color), outer_transparency))
    end
    outside_outer_decal = spawn_or_update_circle(
        outside_outer_decal,
        world,
        player_pos,
        radius_to_decal_scale(max_distance),
        color,
        outer_transparency
    )

    if min_distance and min_distance > 0 and min_distance < max_distance then
        if show_radius_debug() then
            mod:echo(string.format("UPDATE_OUTSIDE: Creating inner circle - radius=%.2fm, transparency=%d%%", min_distance, inner_transparency))
        end
        outside_inner_decal = spawn_or_update_circle(
            outside_inner_decal,
            world,
            player_pos,
            radius_to_decal_scale(min_distance),
            color,
            inner_transparency
        )
    else
        if show_radius_debug() then
            mod:echo("UPDATE_OUTSIDE: Destroying inner circle")
        end
        outside_inner_decal = destroy_circle(outside_inner_decal, world)
    end
end

local function try_spawn_decal()
    if not package_loaded then
        return
    end
    
    local player = Managers.player and Managers.player:local_player(1)
    if not player or not player.player_unit or not ALIVE[player.player_unit] then
        return
    end
    
    local player_unit = player.player_unit
    local player_pos = POSITION_LOOKUP[player_unit]
    if not player_pos then
        return
    end
    
    local world = Managers.world and Managers.world:world("level_world")
    if not world then
        return
    end

    if mod._world ~= world then
        mod._world = world
        mod._physics_world = World.physics_world(world) or World.get_data(world, "physics_world")
    elseif not mod._physics_world then
        mod._physics_world = World.physics_world(world) or World.get_data(world, "physics_world")
    end
    
    local current_peril = get_current_peril()
    local use_height = use_height_projection()
    
    local auto_circle_radius = update_auto_circle(world, player_pos, use_height, current_peril)
    local manual_circle_radius = update_manual_circle(world, player_pos, use_height, current_peril)

    local auto_threshold = get_auto_peril_threshold()
    local manual_threshold = get_manual_peril_threshold()

    local auto_outline_enabled = enable_auto_outline() and current_peril >= auto_threshold
    local manual_outline_enabled = enable_manual_outline() and current_peril >= manual_threshold

    local auto_radius = auto_circle_radius
    local auto_reference_radius = nil
    if auto_outline_enabled and auto_radius == 0 then
        auto_reference_radius = get_explosion_radius() * get_auto_size_multiplier()
        auto_radius = auto_reference_radius
    end

    local manual_radius = manual_circle_radius
    local manual_reference_radius = nil
    if manual_outline_enabled and manual_radius == 0 then
        manual_reference_radius = get_manual_radius() * get_manual_size_multiplier()
        manual_radius = manual_reference_radius
    end

    local base_radius = math.max(auto_radius, manual_radius)
    
    local override_enabled = enable_override_outline()
    local override_color_setting = get_override_outline_color()
    local override_min_distance = get_override_min_distance()
    local override_max_distance_setting = get_override_max_distance()
    local override_max_distance = override_max_distance_setting > 0 and override_max_distance_setting or base_radius
    
    local auto_color_setting = get_auto_outline_color()
    local manual_color_setting = get_manual_outline_color()
    
    local elite_enabled = is_elite_outlines_enabled()

    if base_radius == 0 then
        auto_reference_radius = auto_reference_radius or (auto_outline_enabled and (get_explosion_radius() * get_auto_size_multiplier()) or 0)
        manual_reference_radius = manual_reference_radius or (get_manual_radius() * get_manual_size_multiplier())
        base_radius = math.max(auto_reference_radius or 0, manual_reference_radius or 0)
    end

    if override_enabled then
        if override_max_distance <= override_min_distance then
            if override_max_distance_setting > 0 then
                override_max_distance = override_max_distance_setting
            else
                local fallback = base_radius > 0 and base_radius or 10
                override_max_distance = math.max(override_min_distance + 0.1, fallback)
            end
        end
        if override_max_distance > 0 then
            base_radius = math.max(base_radius, override_max_distance)
        end
        override_enabled = override_max_distance > override_min_distance
    end

    local outside_outline_enabled_setting = mod:get("enable_outside_outline") or false
    local outside_mode = get_outside_outline_mode()
    local outside_color_setting = get_outside_outline_color()
    local outside_enabled = false
    
    if outside_outline_enabled_setting then
        -- Outside circle is enabled if its toggle is on
        -- The mode just determines WHERE it starts counting from
        -- It does NOT depend on whether auto/manual circles are enabled
        outside_enabled = true
    end
    
    local outside_min_setting = get_outside_min_distance()
    local outside_max_setting = get_outside_max_distance()
    
    -- Calculate outside distances independently of base_radius
    -- Default: 15m min, 30m max if not specified
    local outside_min_distance = outside_min_setting > 0 and outside_min_setting or 15
    local outside_max_distance = outside_max_setting > 0 and outside_max_setting or 30
    
    -- Ensure outside zone is beyond any active circles
    if base_radius > 0 then
        outside_min_distance = math.max(outside_min_distance, base_radius)
    end
    
    -- Validate that max > min
    if outside_max_distance <= outside_min_distance then
        outside_enabled = false
    end

    outside_enabled = outside_enabled and outside_max_distance > outside_min_distance
    
    local priorities = {
        override = get_layer_priority("override", 1),
        elite = get_layer_priority("elite", 2),
        auto = get_layer_priority("auto", 3),
        manual = get_layer_priority("manual", 4),
        outside = get_layer_priority("outside", 5),
    }
    
    local override_transparency = get_override_transparency()
    update_override_circles(world, player_pos, override_enabled, override_color_setting, override_min_distance, override_max_distance, override_transparency)
    
    local outside_filter_mode = get_outside_filter_mode()
    local outside_circle_enabled = enable_outside_circle()
    local outside_circle_color = get_outside_circle_color()
    local outside_transparency = get_outside_transparency()
    local outside_extend_detection = mod:get("outside_extend_detection") or false
    
    if show_radius_debug() then
        mod:echo(string.format("=== OUTSIDE CIRCLE DEBUG ==="))
        mod:echo(string.format("outside_circle_enabled: %s", tostring(outside_circle_enabled)))
        mod:echo(string.format("outside_circle_color: %s", tostring(outside_circle_color)))
        mod:echo(string.format("outside_min_distance: %.2fm", outside_min_distance))
        mod:echo(string.format("outside_max_distance: %.2fm", outside_max_distance))
        mod:echo(string.format("outside_transparency: %d", outside_transparency))
        mod:echo(string.format("outside_enabled (outline): %s", tostring(outside_enabled)))
    end
    
    update_outside_circles(world, player_pos, outside_circle_enabled, outside_circle_color, outside_min_distance, outside_max_distance, outside_transparency)

    -- Extend search radius for outside if:
    -- 1. Outline is enabled, OR
    -- 2. Circle is enabled AND extend detection is enabled (cool bleed effect)
    local effective_radius = math.max(
        base_radius,
        override_enabled and override_max_distance or 0,
        outside_enabled and outside_max_distance or 0,
        (outside_circle_enabled and outside_extend_detection) and outside_max_distance or 0
    )
    local any_highlight_enabled = override_enabled or auto_outline_enabled or manual_outline_enabled or outside_enabled or elite_enabled

    if show_radius_debug() then
        mod:echo(string.format("=== RADIUS DEBUG ==="))
        mod:echo(string.format("auto_circle_radius from function: %.2fm", auto_circle_radius))
        mod:echo(string.format("manual_circle_radius from function: %.2fm", manual_circle_radius))
        mod:echo(string.format("auto_radius (used for outline): %.2fm", auto_radius))
        mod:echo(string.format("manual_radius (used for outline): %.2fm", manual_radius))
        mod:echo(string.format("base_radius: %.2fm", base_radius))
        mod:echo(string.format("effective_radius (search): %.2fm", effective_radius))
        
        if auto_outline_enabled then
            mod:echo(string.format("Auto outline: active, radius=%.1fm", auto_radius))
        elseif auto_radius > 0 then
            mod:echo("Auto outline: circle visible, outline disabled")
        end

        if manual_outline_enabled then
            mod:echo(string.format("Manual outline: active, radius=%.1fm", manual_radius))
        elseif manual_radius > 0 and enable_manual_circle() then
            mod:echo("Manual outline: circle visible, outline disabled")
        end

        if override_enabled then
            mod:echo(string.format("Override outline: active (min %.1fm, max %.1fm)", override_min_distance, override_max_distance))
        end

        if outside_enabled then
            mod:echo(string.format("Outside outline: active between %.1fm and %.1fm (filter: %s)", outside_min_distance, outside_max_distance, outside_filter_mode))
        end

        if elite_enabled then
            mod:echo("Elite highlight layer: enabled")
        end
    end
    
    if not any_highlight_enabled or effective_radius <= 0 then
        reset_all_outlines()
        return
    end
    
    local search_radius = effective_radius
    if search_radius <= 0 then
        reset_all_outlines()
        return
    end
    
    local enemies, distances, elite_units, unit_tags, unit_breeds, total_count = find_enemies_in_radius(player_pos, search_radius)
    
    if show_radius_debug() then
        mod:echo(string.format("Psykernautics debug: %d enemies within %.1fm (peril %.0f%%)", total_count, search_radius, current_peril))
    end
    
    local enemy_color_overrides = get_enemy_color_overrides()
    local direction_mode, viewport_cosine = get_direction_filter_settings()
    local player_forward = get_player_forward_vector(player_unit)
    local filter_mode = get_highlight_filter_mode()
    local filter_settings = { mode = filter_mode }
    if filter_mode == "custom" then
        filter_settings.flags = {
            elites = mod:get("filter_include_elites") or false,
            specials = mod:get("filter_include_specials") or false,
            monsters = mod:get("filter_include_monsters") or false,
            ranged = mod:get("filter_include_ranged") or false,
            melee = mod:get("filter_include_melee") or false,
            other = mod:get("filter_include_other") ~= false,
        }
    end
    local category_mode = get_category_color_mode()
    local category_settings = { mode = category_mode }
    if category_mode ~= "circle" then
        category_settings.default = sanitize_color(mod:get("category_default_color"), nil)
        if category_mode == "per_category" then
            category_settings.elite = sanitize_color(mod:get("category_elite_color"), nil)
            category_settings.special = sanitize_color(mod:get("category_special_color"), nil)
            category_settings.monster = sanitize_color(mod:get("category_monster_color"), nil)
            category_settings.ranged = sanitize_color(mod:get("category_ranged_color"), nil)
            category_settings.melee = sanitize_color(mod:get("category_melee_color"), nil)
        end
    end
    local elite_settings = {
        enabled = elite_enabled,
        source = get_elite_color_source(),
        per_zone = {},
    }
    if elite_enabled then
        if elite_settings.source == "single" then
            elite_settings.single = sanitize_color(mod:get("elite_outline_color"), nil)
        elseif elite_settings.source == "per_circle" then
            elite_settings.per_zone = {
                override = sanitize_color(mod:get("elite_override_color"), nil),
                auto = sanitize_color(mod:get("elite_auto_color"), nil),
                manual = sanitize_color(mod:get("elite_manual_color"), nil),
                outside = sanitize_color(mod:get("elite_outside_color"), nil),
            }
        end
    end
    local color_settings = {
        elite = elite_settings,
    }

    local unit_infos = {}
    for unit, _ in pairs(enemies) do
        local unit_pos = POSITION_LOOKUP[unit] or Unit.local_position(unit, 1)
        if unit_pos then
            local to_unit = unit_pos - player_pos
            local direction = normalize_vector(to_unit)
            local dot = Vector3.dot(player_forward, direction)

            local passes_direction = true
            if direction_mode == "half" then
                passes_direction = dot >= 0
            elseif direction_mode == "viewport" then
                passes_direction = dot >= viewport_cosine
            end

            if passes_direction then
                local tags = unit_tags[unit] or EMPTY_TABLE
                local breed = unit_breeds[unit]
                local breed_name = breed and breed.name and string.lower(breed.name)
                local per_enemy_entry = breed_name and enemy_color_overrides[breed_name] or nil

                if not (per_enemy_entry and per_enemy_entry.disabled) then
                    local per_enemy_colors = per_enemy_entry and per_enemy_entry.colors or nil
                    local include_unit = should_include_unit(tags, filter_settings) or per_enemy_colors ~= nil

                    if include_unit then
                        -- NO per-enemy LOS check here - we'll do zone-based LOS later
                        local info = {
                            distance = distances[unit] or 0,
                            is_elite = elite_units[unit] or false,
                            tags = tags,
                            dot = dot,
                            enemy_colors = per_enemy_colors,
                            breed = breed,
                            breed_name = breed_name or "",
                        }
                        info.category_color = get_category_color(tags, category_settings)
                        info.include = true
                        unit_infos[unit] = info
                    end
                end
            end
        end
    end
    
    local override_targets = {}
    local elite_targets = {}
    local auto_targets = {}
    local manual_targets = {}
    local outside_targets = {}
    
    local zone_base_colors = {
        override = override_color_setting,
        auto = auto_color_setting,
        manual = manual_color_setting,
        outside = outside_color_setting,
    }
    
    for unit, info in pairs(unit_infos) do
        local distance = info.distance
        local include = info.include
        
        local candidate_priorities = {}
        
        if override_enabled and include and distance >= override_min_distance and distance <= override_max_distance then
            override_targets[unit] = resolve_unit_color("override", override_color_setting, info, color_settings)
            candidate_priorities.override = priorities.override
        end

        local raw_outside_zone = outside_enabled and distance >= outside_min_distance and distance <= outside_max_distance
        local in_outside_zone = raw_outside_zone and passes_outside_filter(info, outside_filter_mode)
        
        if auto_outline_enabled and include and distance <= auto_radius and not in_outside_zone then
            auto_targets[unit] = resolve_unit_color("auto", auto_color_setting, info, color_settings)
            candidate_priorities.auto = priorities.auto
            if show_radius_debug() and info.is_elite then
                mod:echo(string.format("Elite added to AUTO: dist=%.2fm, auto_radius=%.2fm, in_outside=%s", distance, auto_radius, tostring(in_outside_zone)))
            end
        elseif show_radius_debug() and info.is_elite and auto_outline_enabled and distance > auto_radius and distance < (outside_min_distance or 999) then
            mod:echo(string.format("Elite REJECTED from AUTO: dist=%.2fm > auto_radius=%.2fm, in_gap before outside=%.2fm", distance, auto_radius, outside_min_distance or 0))
        end
        
        if manual_outline_enabled and include and distance <= manual_radius and not in_outside_zone then
            manual_targets[unit] = resolve_unit_color("manual", manual_color_setting, info, color_settings)
            candidate_priorities.manual = priorities.manual
            if show_radius_debug() and distance > manual_radius * 0.9 then
                mod:echo(string.format("Manual: unit at %.2fm <= %.2fm radius", distance, manual_radius))
            end
        end
        
        if in_outside_zone and include then
            outside_targets[unit] = resolve_unit_color("outside", outside_color_setting, info, color_settings)
            candidate_priorities.outside = priorities.outside
        end
        
        if elite_enabled and info.is_elite then
            local zone = nil
            local best_priority = math.huge
            for zone_name, zone_priority in pairs(candidate_priorities) do
                if zone_priority < best_priority then
                    best_priority = zone_priority
                    zone = zone_name
                end
            end
            
            if not zone then
                if in_outside_zone then
                    zone = "outside"
                elseif distance <= base_radius then
                    if override_enabled and distance >= override_min_distance then
                        zone = "override"
                    elseif auto_outline_enabled and distance <= auto_radius then
                        zone = "auto"
                    elseif manual_outline_enabled and distance <= manual_radius then
                        zone = "manual"
                    end
                end
            end
            
            -- Fallback zone assignment - but respect distance limits!
            if not zone then
                if in_outside_zone then
                    zone = "outside"
                elseif auto_outline_enabled and distance <= auto_radius then
                    zone = "auto"
                elseif manual_outline_enabled and distance <= manual_radius then
                    zone = "manual"
                -- Only use generic fallback if outside is NOT enabled (legacy behavior)
                elseif not outside_enabled then
                    zone = (auto_outline_enabled and "auto") or (manual_outline_enabled and "manual") or "override"
                end
            end
            
            if zone then
                local base_color = zone_base_colors[zone] or auto_color_setting
                elite_targets[unit] = resolve_unit_color(zone, base_color, info, color_settings)
                if show_radius_debug() and distance > auto_radius and distance < (outside_min_distance or 999) then
                    mod:echo(string.format("Elite in GAP assigned to zone '%s': dist=%.2fm (auto=%.2fm, outside_min=%.2fm)", zone or "NONE", distance, auto_radius, outside_min_distance or 0))
                end
            end
        end
    end
    
    local layers = {
        { name = "override", priority = priorities.override, storage = override_outlined_units, units = override_targets },
        { name = "elite", priority = priorities.elite, storage = elite_outlined_units, units = elite_targets },
        { name = "auto", priority = priorities.auto, storage = auto_outlined_units, units = auto_targets },
        { name = "manual", priority = priorities.manual, storage = manual_outlined_units, units = manual_targets },
        { name = "outside", priority = priorities.outside, storage = outside_outlined_units, units = outside_targets },
    }
    
    -- ZONE-BASED LINE-OF-SIGHT: Check if any enemies in each zone are visible
    -- This is much more efficient than per-enemy checking
    if require_line_of_sight() then
        for _, layer in ipairs(layers) do
            local zone_has_los = false
            local sample_count = 0
            local max_samples = 3  -- Only check a few enemies per zone for efficiency
            
            -- Sample a few enemies from this zone to check visibility
            for unit, _ in pairs(layer.units) do
                if sample_count >= max_samples then
                    break
                end
                
                if has_line_of_sight(player_unit, unit) then
                    zone_has_los = true
                    break  -- Found at least one visible, zone is visible
                end
                
                sample_count = sample_count + 1
            end
            
            -- If no enemies in this zone are visible, clear the entire zone
            if not zone_has_los and sample_count > 0 then
                if show_radius_debug() then
                    local count = 0
                    for _ in pairs(layer.units) do count = count + 1 end
                    mod:echo(string.format("LOS: Zone '%s' has NO visibility, cleared %d enemies", layer.name, count))
                end
                layer.units = {}  -- Clear all units in this zone
            elseif zone_has_los and show_radius_debug() then
                local count = 0
                for _ in pairs(layer.units) do count = count + 1 end
                mod:echo(string.format("LOS: Zone '%s' has visibility, keeping %d enemies", layer.name, count))
            end
        end
    end
    
    table.sort(layers, function(a, b)
        if a.priority == b.priority then
            return a.name < b.name
        end
        return a.priority < b.priority
    end)
    
    local occupied_units = {}
    for _, layer in ipairs(layers) do
        for unit, _ in pairs(occupied_units) do
            if layer.units[unit] then
                layer.units[unit] = nil
            end
        end
        for unit, _ in pairs(layer.units) do
            occupied_units[unit] = true
        end
    end

    local outline_limit = get_outline_limit()
    if outline_limit ~= nil then
        if outline_limit <= 0 then
            if show_radius_debug() then
                mod:echo("Outline cap set to 0: clearing all layers")
            end
            for _, layer in ipairs(layers) do
                layer.units = {}
            end
            outline_limit = 0
        end
    end

    if outline_limit and outline_limit > 0 then
        local used = 0
        for _, layer in ipairs(layers) do
            local units = layer.units
            local count = 0
            for _ in pairs(units) do
                count = count + 1
            end

            if count > 0 then
                if used >= outline_limit then
                    if show_radius_debug() then
                        mod:echo(string.format("Outline cap reached: clearing layer '%s'", layer.name))
                    end
                    layer.units = {}
                else
                    local remaining = outline_limit - used
                    if count > remaining then
                        local entries = {}
                        for unit, color in pairs(units) do
                            entries[#entries + 1] = {
                                unit = unit,
                                color = color,
                                distance = unit_infos[unit] and unit_infos[unit].distance or math.huge,
                            }
                        end
                        table.sort(entries, function(a, b)
                            if a.distance == b.distance then
                                return tostring(a.unit) < tostring(b.unit)
                            end
                            return a.distance < b.distance
                        end)

                        local trimmed = {}
                        for i = 1, remaining do
                            local entry = entries[i]
                            if not entry then
                                break
                            end
                            trimmed[entry.unit] = entry.color
                        end

                        if show_radius_debug() then
                            mod:echo(string.format(
                                "Outline cap trimmed layer '%s' from %d to %d (limit %d)",
                                layer.name,
                                count,
                                remaining,
                                outline_limit
                            ))
                        end

                        layer.units = trimmed
                        used = outline_limit
                    else
                        used = used + count
                    end
                end
            end
        end
    end
    
    for _, layer in ipairs(layers) do
        sync_outline_layer(layer.storage, layer.units)
    end
end

local function destroy_decal()
    local world = nil
    
    if auto_decal and Unit.is_valid(auto_decal) then
        world = Unit.world(auto_decal)
    elseif manual_decal and Unit.is_valid(manual_decal) then
        world = Unit.world(manual_decal)
    elseif auto_below_decal and Unit.is_valid(auto_below_decal) then
        world = Unit.world(auto_below_decal)
    elseif manual_below_decal and Unit.is_valid(manual_below_decal) then
        world = Unit.world(manual_below_decal)
    elseif override_outer_decal and Unit.is_valid(override_outer_decal) then
        world = Unit.world(override_outer_decal)
    elseif outside_outer_decal and Unit.is_valid(outside_outer_decal) then
        world = Unit.world(outside_outer_decal)
    else
        for i = 1, #auto_height_decals do
            if auto_height_decals[i] and Unit.is_valid(auto_height_decals[i]) then
                world = Unit.world(auto_height_decals[i])
                break
            end
        end
        
        if not world then
            for i = 1, #manual_height_decals do
                if manual_height_decals[i] and Unit.is_valid(manual_height_decals[i]) then
                    world = Unit.world(manual_height_decals[i])
                    break
                end
            end
        end
    end
    
    if world then
        auto_decal = destroy_circle(auto_decal, world)
        auto_below_decal = destroy_circle(auto_below_decal, world)
        for i = 1, #auto_height_decals do
            auto_height_decals[i] = destroy_circle(auto_height_decals[i], world)
        end
        auto_height_decals = {}
        
        manual_decal = destroy_circle(manual_decal, world)
        manual_below_decal = destroy_circle(manual_below_decal, world)
        for i = 1, #manual_height_decals do
            manual_height_decals[i] = destroy_circle(manual_height_decals[i], world)
        end
        manual_height_decals = {}

        override_outer_decal = destroy_circle(override_outer_decal, world)
        override_inner_decal = destroy_circle(override_inner_decal, world)
        outside_outer_decal = destroy_circle(outside_outer_decal, world)
        outside_inner_decal = destroy_circle(outside_inner_decal, world)
    end
    
    -- Note: reset_all_outlines() removed - destroying circle decals shouldn't reset enemy outlines
    mod._world = nil
    mod._physics_world = nil
end

mod:hook_safe("PresenceEntryHandler", "update", function()
    local game_state = Managers.presence and Managers.presence._current_game_state_name
    
    if game_state == "StateGameplay" then
        try_spawn_decal()
    else
        destroy_decal()
    end
end)

mod:hook_safe("GameModeManager", "update", function()
    if package_loaded then
        try_spawn_decal()
    end
end)

mod.on_disabled = function()
    destroy_decal()
end

mod.on_unload = function()
    destroy_decal()
end

mod.on_setting_changed = function(setting_id)
    -- Circle-related settings that only need decal refresh (lightweight)
    if setting_id == "auto_size_multiplier" or 
       setting_id == "manual_radius" or 
       setting_id == "manual_size_multiplier" or
       setting_id == "enable_auto_circle" or
       setting_id == "enable_manual_circle" or
       setting_id == "enable_outside_circle" or
       setting_id == "outside_circle_color" or
       setting_id == "outside_transparency" or
       setting_id == "override_transparency" or
       setting_id == "auto_height_count" or
       setting_id == "manual_height_count" or
       setting_id == "height_projection" or
       setting_id == "auto_transparency" or
       setting_id == "manual_transparency" or
       setting_id == "auto_circle_color" or
       setting_id == "manual_circle_color" or
       setting_id == "auto_peril_threshold" or
       setting_id == "manual_peril_threshold" or
       setting_id == "show_radius_debug" then
        destroy_decal()
        return
    end

    if setting_id == "reset_highlights" and mod:get("reset_highlights") then
        reset_all_outlines()
        mod:set("reset_highlights", false)
        return
    end

    if setting_id == "elite_color_source" then
        mod._enemy_override_dirty = true
    end

    -- Settings that require full outline reset (expensive)
    local full_reset_settings = {
        highlight_direction_mode = true,
        highlight_viewport_angle = true,
        highlight_filter_mode = true,
        filter_include_elites = true,
        filter_include_specials = true,
        filter_include_monsters = true,
        filter_include_ranged = true,
        filter_include_melee = true,
        filter_include_other = true,
        category_color_mode = true,
        outside_extend_detection = true,
    }

    -- Check if this is a per-enemy color setting or enable toggle
    if setting_id == "enable_per_enemy_colors" or string.match(setting_id, "^enemy_color_") then
        mod._enemy_override_dirty = true
        -- Clear all layers since per-enemy affects everything
        clear_outlines(auto_outlined_units)
        clear_outlines(manual_outlined_units)
        clear_outlines(override_outlined_units)
        clear_outlines(elite_outlined_units)
        clear_outlines(outside_outlined_units)
        return
    end

    if full_reset_settings[setting_id] then
        reset_all_outlines()
        return
    end

    local layer_clear_map = {
        enable_auto_outline = auto_outlined_units,
        auto_outline_color = auto_outlined_units,
        enable_manual_outline = manual_outlined_units,
        manual_outline_color = manual_outlined_units,
        enable_override_outline = override_outlined_units,
        override_outline_color = override_outlined_units,
        override_min_distance = override_outlined_units,
        override_max_distance = override_outlined_units,
        enable_elite_outlines = elite_outlined_units,
        elite_color_source = elite_outlined_units,
        elite_outline_color = elite_outlined_units,
        elite_auto_color = elite_outlined_units,
        elite_manual_color = elite_outlined_units,
        elite_override_color = elite_outlined_units,
        elite_outside_color = elite_outlined_units,
        enable_outside_outline = outside_outlined_units,
        outside_outline_mode = outside_outlined_units,
        outside_outline_color = outside_outlined_units,
        outside_filter_mode = outside_outlined_units,
        outside_min_distance = outside_outlined_units,
        outside_max_distance = outside_outlined_units,
        priority_override = override_outlined_units,
        priority_elite = elite_outlined_units,
        priority_auto = auto_outlined_units,
        priority_manual = manual_outlined_units,
        priority_outside = outside_outlined_units,
        -- Category colors only clear elite layer since they affect non-elites
        category_default_color = auto_outlined_units,
        category_elite_color = elite_outlined_units,
        category_special_color = elite_outlined_units,
        category_monster_color = elite_outlined_units,
        category_ranged_color = auto_outlined_units,
        category_melee_color = auto_outlined_units,
    }

    local target = layer_clear_map[setting_id]
    if target then
        clear_outlines(target)
    end
end

