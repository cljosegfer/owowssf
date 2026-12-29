-- Icy Veins: 60s cooldown (was 180s). Duration and the client-side cooldown
-- display are handled in lua_scripts/icy_veins.lua.
DELETE FROM `spell_cooldown_overrides` WHERE `Id` = 12472;
INSERT INTO `spell_cooldown_overrides` (`Id`, `RecoveryTime`, `CategoryRecoveryTime`, `StartRecoveryTime`, `StartRecoveryCategory`, `Comment`) VALUES
(12472, 60000, 0, 0, 0, 'Icy Veins - 60s cooldown');
