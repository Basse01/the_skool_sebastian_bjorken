SELECT
    Utbildningsnamn,
    COUNT(*) AS Beviljade
FROM
    applications_2025
WHERE
    utbildningsområde = 'Data/IT'
    AND beslut = 'Beviljad'
GROUP BY
    Utbildningsnamn
ORDER BY
    Beviljade DESC;