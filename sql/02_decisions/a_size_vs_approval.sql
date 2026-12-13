-- 2a) Window function: does application size (requested seats) affect approval?
-- NTILE(4) splits applications into four equal-sized groups, from smallest to largest
-- Why: helps The Skool decide how large a program to apply 
WITH sized AS (
    SELECT
        "Sökta platser totalt" AS seats,
        "Beslut",
        NTILE(4) OVER (ORDER BY "Sökta platser totalt") AS size_group
    FROM applications
    WHERE "Sökta platser totalt" IS NOT NULL
)
SELECT
    size_group,
    MIN(seats) AS min_seats,
    MAX(seats) AS max_seats,
    COUNT(*) AS antal,
    ROUND(100.0 * SUM(CASE WHEN "Beslut" = 'Beviljad' THEN 1 ELSE 0 END) / COUNT(*), 1) AS andel_beviljad
FROM sized
GROUP BY size_group
ORDER BY size_group;