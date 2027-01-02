-- Unlocks transmog appearances when a weapon or armor piece enters the bags,
-- instead of waiting for it to be equipped.
-- mod-transmog only does this for soulbound items, so BoE drops and group roll
-- wins are missed. Its own "transmog add" command is used because it updates the
-- module's in-memory collection as well as the database, and ignores duplicates.
-- Trade, mail and guild bank items do not fire this event; they are picked up at
-- login by Transmogrification.ResetRetroActiveAppearancesFlag = 1.

local PLAYER_EVENT_ON_STORE_NEW_ITEM = 53
local ITEM_CLASS_WEAPON = 2
local ITEM_CLASS_ARMOR  = 4

local function OnStoreNewItem(event, player, item, count)
    if not item then return end

    local class = item:GetClass()
    if class ~= ITEM_CLASS_WEAPON and class ~= ITEM_CLASS_ARMOR then return end

    -- Global RunCommand runs as console, so the player needs no GM level.
    RunCommand("transmog add " .. player:GetName() .. " " .. item:GetEntry())
end

RegisterPlayerEvent(PLAYER_EVENT_ON_STORE_NEW_ITEM, OnStoreNewItem)
print(">> Transmog on pickup loaded.")
