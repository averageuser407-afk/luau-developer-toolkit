-- Manual Studio test. Install WeightedRandom under the same parent as this Script.
local WeightedRandom = require(script.Parent.LuauDeveloperToolkit.WeightedRandom)

local result, err = WeightedRandom.choose({
    { name = "A", weight = 1 },
    { name = "B", weight = 1 },
})

assert(result == "A" or result == "B", err or "Unexpected result")
print("WeightedRandom basic test passed:", result)

local invalidResult, invalidError = WeightedRandom.choose({})
assert(invalidResult == nil and invalidError ~= nil, "Empty list should fail validation")
print("WeightedRandom invalid-input test passed")
