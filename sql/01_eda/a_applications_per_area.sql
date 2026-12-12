-- 1a) Number of applications per education area, most applications first
SELECT
    "Utbildningsområde",
    COUNT(*) AS antal
FROM applications
GROUP BY "Utbildningsområde"
ORDER BY antal DESC;