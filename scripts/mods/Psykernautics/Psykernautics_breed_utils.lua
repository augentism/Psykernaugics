local Breeds = require("scripts/settings/breed/breeds")

local BreedUtils = {}

local BREED_ALIAS_MAP = {
    chaos_hound_mutator = "chaos_hound",
    cultist_mutant_mutator = "cultist_mutant",
}

local BREED_BLACKLIST = {}

local CUSTOM_LABEL_OVERRIDES = {
    chaos_newly_infected = {
        en = "Newly Infected",
    },
    chaos_armored_infected = {
        en = "Newly Infected (Armored)",
    },
}

local BASE_ALIAS_LOOKUP = {}
for alias, base in pairs(BREED_ALIAS_MAP) do
    local list = BASE_ALIAS_LOOKUP[base]
    if not list then
        list = {}
        BASE_ALIAS_LOOKUP[base] = list
    end
    list[#list + 1] = alias
end

local function category_from_tags(tags)
    if tags.monster or tags.captain then
        return 1
    elseif tags.special then
        return 2
    elseif tags.elite then
        return 3
    elseif tags.horde or tags.roamer then
        return 4
    end

    return 5
end

local function normalize_sort_source(source, fallback)
    if type(source) ~= "string" then
        source = tostring(source or fallback)
    end

    return string.lower(source)
end

function BreedUtils.resolve_alias(name)
    return BREED_ALIAS_MAP[name] or name
end

function BreedUtils.alias_map()
    return BREED_ALIAS_MAP
end

function BreedUtils.aliases_for_base(name)
    return BASE_ALIAS_LOOKUP[name]
end

function BreedUtils.custom_label(breed_name)
    return CUSTOM_LABEL_OVERRIDES[breed_name]
end

function BreedUtils.is_supported_minion(breed_name, breed)
    if BREED_BLACKLIST[breed_name] then
        return false
    end

    if BREED_ALIAS_MAP[breed_name] then
        return false
    end

    local tags = breed.tags
    return tags and tags.minion or false
end

function BreedUtils.build_sorted_entries()
    local entries = {}

    for breed_name, breed in pairs(Breeds) do
        if BreedUtils.is_supported_minion(breed_name, breed) then
            local tags = breed.tags or {}
            entries[#entries + 1] = {
                name = breed_name,
                category = category_from_tags(tags),
                sort_name = normalize_sort_source(breed.display_name, breed_name),
                breed = breed,
            }
        end
    end

    table.sort(entries, function(a, b)
        if a.category == b.category then
            if a.sort_name == b.sort_name then
                return a.name < b.name
            end
            return a.sort_name < b.sort_name
        end
        return a.category < b.category
    end)

    return entries
end

function BreedUtils.get_sorted_breed_names()
    local entries = BreedUtils.build_sorted_entries()
    local result = {}

    for i = 1, #entries do
        result[i] = entries[i].name
    end

    return result
end

function BreedUtils.get_supported_breeds()
    return BreedUtils.build_sorted_entries()
end

function BreedUtils.get_default_display_key(breed_name)
    local breed = Breeds[breed_name]
    if breed then
        return breed.display_name or breed_name
    end

    return breed_name
end

return BreedUtils
