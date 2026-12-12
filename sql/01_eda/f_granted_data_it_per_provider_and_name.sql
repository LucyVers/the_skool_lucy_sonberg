-- 1f) Number of GRANTED applications per provider and program name within Data/IT
SELECT
    "Utbildningsanordnare administrativ enhet",
    "Utbildningsnamn",
    COUNT(*) AS antal
FROM applications
WHERE "Beslut" = 'Beviljad'
    AND "Utbildningsområde" = 'Data/IT'
GROUP BY "Utbildningsanordnare administrativ enhet", "Utbildningsnamn"
ORDER BY antal DESC, "Utbildningsanordnare administrativ enhet";