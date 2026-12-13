SELECT
    Län,
    COUNT(*) AS Beviljade
FROM
    applications_2025
WHERE
    Beslut = 'Beviljad'
    AND Län != 'Flera kommuner'
GROUP BY
    Län
ORDER BY
    Beviljade DESC
LIMIT
    5;