-- =============================================================
-- Parche Base acore_world: Blood Elf Druid (Raza 10 / Clase 11)
-- =============================================================

-- 1. Posición e información de inicio (Isla Caminante del Sol - Elfo de Sangre)
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 11;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`)
SELECT 10, 11, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`
FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 2 LIMIT 1;

-- 2. Barras de acción iniciales (Copiadas del Druida Tauren - Raza 6)
DELETE FROM `playercreateinfo_action` WHERE `race` = 10 AND `class` = 11;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`)
SELECT 10, 11, `button`, `action`, `type`
FROM `playercreateinfo_action`
WHERE `race` = 6 AND `class` = 11;

-- Inyectar racial de Elfo de Sangre (Torrente Arcano: 28730) en el botón 3
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(10, 11, 3, 28730, 0);

-- 3. Competencias de armas de Druida para Elfo de Sangre (raceMask 512 / classMask 1024)
DELETE FROM `playercreateinfo_skills`
WHERE `raceMask` = 512 AND `classMask` = 1024
  AND `skill` IN (136, 54, 160, 173, 473, 229, 162);

INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`) VALUES
(512, 1024, 136, 0, 'Blood Elf Druid - Staves'),
(512, 1024, 54,  0, 'Blood Elf Druid - Maces'),
(512, 1024, 160, 0, 'Blood Elf Druid - Two-Handed Maces'),
(512, 1024, 173, 0, 'Blood Elf Druid - Daggers'),
(512, 1024, 473, 0, 'Blood Elf Druid - Fist Weapons'),
(512, 1024, 229, 0, 'Blood Elf Druid - Polearms'),
(512, 1024, 162, 0, 'Blood Elf Druid - Unarmed');