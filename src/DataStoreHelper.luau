--!strict
-- Server-only DataStore helpers. Returns (success, valueOrError).

local DataStoreService = game:GetService("DataStoreService")

local DataStoreHelper = {}

local DEFAULT_ATTEMPTS = 3
local RETRY_DELAY_SECONDS = 1

local function retry<T>(operation: () -> T, attempts: number?): (boolean, T | string)
    local maxAttempts = attempts or DEFAULT_ATTEMPTS
    assert(maxAttempts >= 1 and maxAttempts % 1 == 0, "attempts must be a positive integer")

    local lastError = "Unknown DataStore error"
    for attempt = 1, maxAttempts do
        local success, result = pcall(operation)
        if success then
            return true, result
        end

        lastError = tostring(result)
        if attempt < maxAttempts then
            task.wait(RETRY_DELAY_SECONDS * attempt)
        end
    end

    return false, lastError
end

function DataStoreHelper.get(storeName: string, key: string, attempts: number?)
    assert(storeName ~= "", "storeName cannot be empty")
    assert(key ~= "", "key cannot be empty")

    local store = DataStoreService:GetDataStore(storeName)
    return retry(function()
        return store:GetAsync(key)
    end, attempts)
end

function DataStoreHelper.update(
    storeName: string,
    key: string,
    transformFunction: (any) -> any,
    attempts: number?
)
    assert(storeName ~= "", "storeName cannot be empty")
    assert(key ~= "", "key cannot be empty")
    assert(type(transformFunction) == "function", "transformFunction must be a function")

    local store = DataStoreService:GetDataStore(storeName)
    return retry(function()
        return store:UpdateAsync(key, transformFunction)
    end, attempts)
end

return DataStoreHelper
