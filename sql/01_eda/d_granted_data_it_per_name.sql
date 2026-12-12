-- 1d) Number of GRANTED applications per program name within Data/IT
SELECT
    "Utbildningsnamn",
    COUNT(*) AS antal
FROM applications
WHERE "Beslut" = 'Beviljad'
    AND "Utbildningsområde" = 'Data/IT'
GROUP BY "Utbildningsnamn"
ORDER BY antal DESC;