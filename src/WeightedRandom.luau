--!strict
-- Weighted selection helper. Intended for server-side reward/RNG logic.

local WeightedRandom = {}

export type Entry = {
    name: string,
    weight: number,
}

local function validate(entries: {Entry}): (boolean, string?)
    if #entries == 0 then
        return false, "Entries cannot be empty"
    end

    local total = 0
    for index, entry in ipairs(entries) do
        if type(entry.name) ~= "string" or entry.name == "" then
            return false, ("Entry %d must have a non-empty name"):format(index)
        end
        if type(entry.weight) ~= "number" or entry.weight ~= entry.weight
            or entry.weight <= 0 or entry.weight == math.huge then
            return false, ("Entry %d must have a finite positive weight"):format(index)
        end
        total += entry.weight
    end

    if total == math.huge then
        return false, "Total weight is too large"
    end
    return true
end

function WeightedRandom.choose(entries: {Entry}, randomObject: Random?): (string?, string?)
    local valid, validationError = validate(entries)
    if not valid then
        return nil, validationError
    end

    local totalWeight = 0
    for _, entry in ipairs(entries) do
        totalWeight += entry.weight
    end

    local rng = randomObject or Random.new()
    local target = rng:NextNumber(0, totalWeight)
    local cumulative = 0

    for _, entry in ipairs(entries) do
        cumulative += entry.weight
        if target < cumulative then
            return entry.name, nil
        end
    end

    -- Floating-point edge-case fallback.
    return entries[#entries].name, nil
end

function WeightedRandom.getTotalWeight(entries: {Entry}): (number?, string?)
    local valid, validationError = validate(entries)
    if not valid then
        return nil, validationError
    end

    local total = 0
    for _, entry in ipairs(entries) do
        total += entry.weight
    end
    return total, nil
end

return WeightedRandom
