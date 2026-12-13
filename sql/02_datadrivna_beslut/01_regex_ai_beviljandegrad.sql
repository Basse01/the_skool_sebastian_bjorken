/*
Question: Do programs with "AI" in the name have a lower approval rate than other programs?
Technique: Regex (regexp_matches with word boundary \b)
Why it matters for The Skool: AI is a hot topic, so it is tempting to build programs around it. 
This shows whether that actually increases the chance of approval or if it is a risk.
 */
SELECT
    CASE
        WHEN regexp_matches (Utbildningsnamn, '\bAI\b') THEN 'AI-utbildningar'
        ELSE 'Övriga utbildningar'
    END AS kategori,
    COUNT(*) AS ansokningar,
    SUM(
        CASE
            WHEN Beslut = 'Beviljad' THEN 1
            ELSE 0
        END
    ) AS beviljade,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN Beslut = 'Beviljad' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        1
    ) AS beviljandegrad_procent
FROM
    applications_2025
GROUP BY
    kategori
ORDER BY
    beviljandegrad_procent DESC;