-- 2b) Set operation: counties without any granted Data/IT program ("white spots")
-- Why: shows where The Skool could start a Data/IT program with less local competition
-- Note: "Flera kommuner" is excluded, it is not a county

-- Counties where Data/IT was applied for but never granted
SELECT "Län" FROM applications
WHERE "Utbildningsområde" = 'Data/IT' AND "Län" <> 'Flera kommuner'
EXCEPT
SELECT "Län" FROM applications
WHERE "Utbildningsområde" = 'Data/IT' AND "Beslut" = 'Beviljad'
ORDER BY "Län";

-- Counties where nobody applied for Data/IT at all
SELECT "Län" FROM applications
WHERE "Län" <> 'Flera kommuner'
EXCEPT
SELECT "Län" FROM applications
WHERE "Utbildningsområde" = 'Data/IT'
ORDER BY "Län";