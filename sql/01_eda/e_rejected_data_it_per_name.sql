-- 1e) Number of REJECTED applications per program name within Data/IT
-- Note: some names differ only in spelling/case and are counted separately
SELECT
    "Utbildningsnamn",
    COUNT(*) AS antal
FROM applications
WHERE "Beslut" = 'Avslag'
    AND "Utbildningsområde" = 'Data/IT'
GROUP BY "Utbildningsnamn"
ORDER BY antal DESC;