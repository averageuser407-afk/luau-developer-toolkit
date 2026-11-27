-- Example server-side RemoteEvent throttling.
-- Create a RemoteEvent named RequestReward in ReplicatedStorage first.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RateLimiter = require(
    script.Parent.LuauDeveloperToolkit.RateLimiter
)

local requestReward = ReplicatedStorage:WaitForChild("RequestReward")
local limiter = RateLimiter.new(5, 3) -- 3 requests per 5 seconds

Players.PlayerRemoving:Connect(function(player)
    limiter:removePlayer(player.UserId)
end)

requestReward.OnServerEvent:Connect(function(player)
    if not limiter:allow(player.UserId) then
        warn(("Rate-limited reward request from %s"):format(player.Name))
        return
    end

    -- Validate eligibility and grant the reward on the server here.
    print("Accepted reward request from", player.Name)
end)
