-- Icy Veins: 60s duration, and sync the client's cooldown display.
--
-- The cooldown itself lives in spell_cooldown_overrides
-- (icy_veins_cooldown.sql). The client starts its own 3 min timer from its
-- local Spell.dbc, so it is replaced with the server's remaining cooldown.
-- Do not use ResetSpellCooldown here: it also wipes the server cooldown.

local ICY_VEINS     = 12472
local DURATION_MS   = 60000
local SYNC_DELAY_MS = 200 -- the cooldown is set after the cast hook runs

local PLAYER_EVENT_ON_SPELL_CAST = 5
local PLAYER_EVENT_ON_AURA_APPLY = 64

local SMSG_SPELL_COOLDOWN = 0x134
local SMSG_CLEAR_COOLDOWN = 0x1DE

RegisterPlayerEvent(PLAYER_EVENT_ON_AURA_APPLY, function(event, player, aura)
    if aura:GetAuraId() ~= ICY_VEINS then return end
    -- Already extended (e.g. restored on login): keep the remaining time.
    if aura:GetMaxDuration() == DURATION_MS then return end

    aura:SetMaxDuration(DURATION_MS)
    aura:SetDuration(DURATION_MS)
end)

RegisterPlayerEvent(PLAYER_EVENT_ON_SPELL_CAST, function(event, player, spell)
    if spell:GetEntry() ~= ICY_VEINS then return end

    local guid = player:GetGUID()
    CreateLuaEvent(function()
        local p = GetPlayerByGUID(guid)
        if not p then return end

        local clear = CreatePacket(SMSG_CLEAR_COOLDOWN, 12)
        clear:WriteULong(ICY_VEINS)
        clear:WriteGUID(guid)
        p:SendPacket(clear)

        -- Includes Ice Floes' cooldown reduction.
        local remaining = p:GetSpellCooldownDelay(ICY_VEINS)
        if remaining > 0 then
            local cooldown = CreatePacket(SMSG_SPELL_COOLDOWN, 17)
            cooldown:WriteGUID(guid)
            cooldown:WriteUByte(0)
            cooldown:WriteULong(ICY_VEINS)
            cooldown:WriteULong(remaining)
            p:SendPacket(cooldown)
        end
    end, SYNC_DELAY_MS, 1)
end)

print(">> Icy Veins (60s duration) loaded.")
