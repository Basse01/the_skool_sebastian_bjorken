SELECT
    Utbildningsnamn,
    COUNT(*) AS Avslagna
FROM
    applications_2025
WHERE
    utbildningsområde = 'Data/IT'
    AND beslut = 'Avslag'
GROUP BY
    Utbildningsnamn
ORDER BY
    Avslagna DESC;