-- 1c) Number of REJECTED applications per education area
SELECT
    "Utbildningsområde",
    COUNT(*) AS antal
FROM applications
WHERE "Beslut" = 'Avslag'
GROUP BY "Utbildningsområde"
ORDER BY antal DESC;