-- 1b) Number of GRANTED applications per education area
SELECT
    "Utbildningsområde",
    COUNT(*) AS antal
FROM applications
WHERE "Beslut" = 'Beviljad'
GROUP BY "Utbildningsområde"
ORDER BY antal DESC;