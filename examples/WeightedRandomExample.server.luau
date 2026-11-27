-- Place this Script under ServerScriptService after installing the modules.

local WeightedRandom = require(
    script.Parent.LuauDeveloperToolkit.WeightedRandom
)

local rewards = {
    { name = "Common", weight = 80 },
    { name = "Uncommon", weight = 15 },
    { name = "Rare", weight = 4 },
    { name = "Legendary", weight = 1 },
}

local reward, err = WeightedRandom.choose(rewards)
if not reward then
    warn("Could not roll reward:", err)
else
    print("Reward:", reward)
end
