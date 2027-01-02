-- Teaches Parry to every mage on login.
--
-- The mage parry cap is raised in C++ (StatSystem.cpp:UpdateParryPercentage);
-- without that change this spell has no effect for mages.

local PLAYER_EVENT_ON_LOGIN = 3
local CLASS_MAGE = 8
local SPELL_PARRY = 3127

RegisterPlayerEvent(PLAYER_EVENT_ON_LOGIN, function(event, player)
    if player:GetClass() == CLASS_MAGE and not player:HasSpell(SPELL_PARRY) then
        player:LearnSpell(SPELL_PARRY)
    end
end)

print(">> mage_parry loaded.")
