-- 1d) Number of GRANTED applications per program name within Data/IT
-- Note: some names differ only in spelling/case (e.g. "UX Designer" vs "UX-designer") and are counted separately
SELECT
    "Utbildningsnamn",
    COUNT(*) AS antal
FROM applications
WHERE "Beslut" = 'Beviljad'
    AND "Utbildningsområde" = 'Data/IT'
GROUP BY "Utbildningsnamn"
ORDER BY antal DESC;