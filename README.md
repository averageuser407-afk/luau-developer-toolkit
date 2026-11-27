# Luau Developer Toolkit

A small, beginner-friendly collection of reusable Roblox Luau modules.

**Status:** starter project. Review and test each module in your own Roblox experience before using it in a live game.

## What's included

- `WeightedRandom.luau` — weighted selection for loot, RNG rolls, and rewards.
- `RateLimiter.luau` — server-side per-player action throttling.
- `DataStoreHelper.luau` — retrying DataStore reads and updates with clear success/error results.
- `AdminPermissions.luau` — UserId-based permission checks.
- `examples/` — short server-side usage examples.
- `tests/` — manual Studio test scripts.

## Installation

1. In Roblox Studio, create a folder named `LuauDeveloperToolkit` in `ServerScriptService`.
2. Add each `.luau` module from `src/` as a `ModuleScript` with the matching name.
3. Copy the examples into ordinary `Script` objects and adjust the example values.
4. For DataStore testing, publish a separate test experience and enable Studio Access to API Services only for that test experience.

## Quick example: weighted random

```lua
local WeightedRandom = require(
    game.ServerScriptService.LuauDeveloperToolkit.WeightedRandom
)

local result = WeightedRandom.choose({
    { name = "Common", weight = 80 },
    { name = "Rare", weight = 18 },
    { name = "Legendary", weight = 2 },
})

print("Rolled:", result)
```

## Quick example: rate limiting

```lua
local Players = game:GetService("Players")
local RateLimiter = require(
    game.ServerScriptService.LuauDeveloperToolkit.RateLimiter
)

local limiter = RateLimiter.new(1, 3) -- 1 second window, 3 actions

Players.PlayerAdded:Connect(function(player)
    limiter: addPlayer(player.UserId)
end)

Players.PlayerRemoving:Connect(function(player)
    limiter: removePlayer(player.UserId)
end)

-- In a server RemoteEvent handler:
-- if not limiter:allow(player.UserId) then return end
```

## Security notes

- Keep DataStore and permission checks on the server.
- Never trust currency, inventory, rarity, or permission values sent by a client.
- Use numeric Roblox UserIds for allowlists, not usernames.
- Rate limiting is one layer of protection, not a substitute for validating every request.
- Do not put secrets or API keys in Roblox scripts.
- DataStore operations can fail; always check the returned success value.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Contributions should include a clear explanation and testing notes.

## License

MIT. See [LICENSE](LICENSE).
