--!strict
-- Simple server-side fixed-window rate limiter, keyed by UserId or another string/number.

local RateLimiter = {}
RateLimiter.__index = RateLimiter

export type Limiter = {
    windowSeconds: number,
    maxActions: number,
    buckets: {[string]: {startedAt: number, count: number}},
    allow: (self: Limiter, key: string | number, now: number?) -> boolean,
    reset: (self: Limiter, key: string | number) -> (),
    removePlayer: (self: Limiter, key: string | number) -> (),
}

function RateLimiter.new(windowSeconds: number, maxActions: number): Limiter
    assert(windowSeconds > 0, "windowSeconds must be greater than zero")
    assert(maxActions >= 1 and maxActions % 1 == 0, "maxActions must be a positive integer")

    return setmetatable({
        windowSeconds = windowSeconds,
        maxActions = maxActions,
        buckets = {},
    }, RateLimiter) :: any
end

function RateLimiter.allow(self: Limiter, key: string | number, now: number?): boolean
    local bucketKey = tostring(key)
    local currentTime = now or os.clock()
    local bucket = self.buckets[bucketKey]

    if not bucket or currentTime - bucket.startedAt >= self.windowSeconds then
        self.buckets[bucketKey] = {
            startedAt = currentTime,
            count = 1,
        }
        return true
    end

    if bucket.count >= self.maxActions then
        return false
    end

    bucket.count += 1
    return true
end

function RateLimiter.reset(self: Limiter, key: string | number)
    self.buckets[tostring(key)] = nil
end

function RateLimiter.removePlayer(self: Limiter, key: string | number)
    self:reset(key)
end

return RateLimiter
