--!strict
-- Server-only permission helper. Use UserIds, not usernames.

local AdminPermissions = {}

-- Replace these example IDs with real numeric UserIds you control.
-- An empty list means nobody is an admin.
local ADMIN_USER_IDS: {[number]: boolean} = {
    -- [123456789] = true,
}

function AdminPermissions.isAdmin(userId: number): boolean
    return ADMIN_USER_IDS[userId] == true
end

return AdminPermissions
