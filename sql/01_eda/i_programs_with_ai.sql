-- 1i) Number of programs whose name contains the word "AI"
-- Regex word boundary (\b) avoids false matches such as "Trainee" or "Maintenance"
SELECT COUNT(*) AS antal
FROM applications
WHERE regexp_matches("Utbildningsnamn", '(?i)\bAI\b');

-- Check: list the matching names to verify the count
SELECT "Utbildningsnamn", "Utbildningsområde", "Beslut"
FROM applications
WHERE regexp_matches("Utbildningsnamn", '(?i)\bAI\b')
ORDER BY "Utbildningsnamn";

-- Insight: decisions for programs with "AI" in the name
SELECT "Beslut", COUNT(*) AS antal
FROM applications
WHERE regexp_matches("Utbildningsnamn", '(?i)\bAI\b')
GROUP BY "Beslut"
ORDER BY antal DESC;