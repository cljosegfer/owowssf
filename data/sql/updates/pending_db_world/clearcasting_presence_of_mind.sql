-- Clearcasting (12536) also grants Presence of Mind (12043).
DELETE FROM `spell_linked_spell`
WHERE `spell_trigger` = 12536 AND `spell_effect` = 12043;
INSERT INTO `spell_linked_spell` (`spell_trigger`, `spell_effect`, `type`, `comment`) VALUES
(12536, 12043, 0, 'Clearcasting - Presence of Mind');