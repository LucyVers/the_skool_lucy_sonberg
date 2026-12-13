-- 2c) Regex: are English or Swedish program names granted more often within Data/IT?
-- Why: helps The Skool choose a name for a new program
-- English = name contains a common English job title (word boundary \b); "specialist" excluded since it is the same in Swedish
WITH named AS (
    SELECT
        "Beslut",
        CASE
            WHEN regexp_matches("Utbildningsnamn",
                '(?i)\b(developer|engineer|designer|analyst|programmer|architect|consultant|scientist|administrator|tester|manager)\b')
            THEN 'English'
            ELSE 'Swedish/other'
        END AS name_language
    FROM applications
    WHERE "Utbildningsområde" = 'Data/IT'
)
SELECT
    name_language,
    COUNT(*) AS antal,
    SUM(CASE WHEN "Beslut" = 'Beviljad' THEN 1 ELSE 0 END) AS beviljade,
    ROUND(100.0 * SUM(CASE WHEN "Beslut" = 'Beviljad' THEN 1 ELSE 0 END) / COUNT(*), 1) AS andel_beviljad
FROM named
GROUP BY name_language
ORDER BY andel_beviljad DESC;