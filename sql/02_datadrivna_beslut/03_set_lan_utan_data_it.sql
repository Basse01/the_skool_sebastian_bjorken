/*
Question: In which counties were programs approved, but none within Data/IT?
Technique: Set operation (EXCEPT)
Why it matters for The Skool: Shows where there is demand for vocational education but no new Data/IT competition.
These are potential markets for The Skool's next application.
Note: 'Flera kommuner' is excluded since it is not a county.
 */
SELECT
    Län
FROM
    applications_2025
WHERE
    Beslut = 'Beviljad'
    AND Län != 'Flera kommuner'
EXCEPT
SELECT
    Län
FROM
    applications_2025
WHERE
    Beslut = 'Beviljad'
    AND Utbildningsområde = 'Data/IT'
ORDER BY
    Län;