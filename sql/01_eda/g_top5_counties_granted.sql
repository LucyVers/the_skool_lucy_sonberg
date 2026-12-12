-- 1g) Top 5 counties by number of granted applications
-- Note: "Flera kommuner" (103 granted) is excluded, it is not a county but programs run in several municipalities
SELECT
    "Län",
    COUNT(*) AS antal
FROM applications
WHERE "Beslut" = 'Beviljad'
    AND "Län" <> 'Flera kommuner'
GROUP BY "Län"
ORDER BY antal DESC, "Län"
LIMIT 5;