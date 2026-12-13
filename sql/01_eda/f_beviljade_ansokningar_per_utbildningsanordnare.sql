SELECT
    "Utbildningsanordnare administrativ enhet",
    Utbildningsnamn,
    COUNT(*) AS Beviljade
FROM
    applications_2025
WHERE
    Utbildningsområde = 'Data/IT'
    AND Beslut = 'Beviljad'
GROUP BY
    "Utbildningsanordnare administrativ enhet",
    Utbildningsnamn
ORDER BY
    Beviljade DESC;