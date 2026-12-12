-- 1h) Share of distance and campus-bound programs per education area (percent)
SELECT
    "Utbildningsområde",
    COUNT(*) AS antal,
    ROUND(100.0 * SUM(CASE WHEN "Studieform" = 'Distans' THEN 1 ELSE 0 END) / COUNT(*), 1) AS andel_distans,
    ROUND(100.0 * SUM(CASE WHEN "Studieform" = 'Bunden' THEN 1 ELSE 0 END) / COUNT(*), 1) AS andel_bunden
FROM applications
GROUP BY "Utbildningsområde"
ORDER BY andel_distans DESC;