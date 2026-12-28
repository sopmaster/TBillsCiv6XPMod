-- TBill's Civ6 XP Mod
-- Removes the Barbarian XP cap so units gain full, normal combat experience
-- against Barbarians for the entire game (including all modifiers from
-- governments, policy cards, city-states, buildings, wonders, etc.).

-- Default is 2 (units stop receiving full XP from Barbarians after Level 2; base game EXPERIENCE_MAX_LEVEL is 6)
UPDATE GlobalParameters
SET Value = '6'
WHERE Name = 'EXPERIENCE_MAX_BARB_LEVEL';

-- Default is 1 (reduces Barbarian XP gain once the cap is reached)
UPDATE GlobalParameters
SET Value = '8'
WHERE Name = 'EXPERIENCE_BARB_SOFT_CAP';
