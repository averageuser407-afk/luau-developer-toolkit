-- Server Script example. Test in a separate published test experience.

local DataStoreHelper = require(
    script.Parent.LuauDeveloperToolkit.DataStoreHelper
)

local success, data = DataStoreHelper.get("ToolkitExample_v1", "ExamplePlayer")
if not success then
    warn("Load failed:", data)
    return
end

local currentData = data or { coins = 0 }

local saveSuccess, savedData = DataStoreHelper.update(
    "ToolkitExample_v1",
    "ExamplePlayer",
    function(oldData)
        oldData = oldData or { coins = 0 }
        oldData.coins = math.max(0, (oldData.coins or 0) + 10)
        return oldData
    end
)

if not saveSuccess then
    warn("Save failed:", savedData)
else
    print("Saved data:", savedData)
end
