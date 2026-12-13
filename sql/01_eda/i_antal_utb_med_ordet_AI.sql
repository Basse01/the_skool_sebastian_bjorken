-- LIKE is case-sensitive, matches 'AI' but not 'ai' inside words like 'Trainee' for example
SELECT
    COUNT(*) AS antal_ansokningar,
    COUNT(DISTINCT Utbildningsnamn) AS antal_unika_utbildningsnamn
FROM
    applications_2025
WHERE
    Utbildningsnamn LIKE '%AI%';