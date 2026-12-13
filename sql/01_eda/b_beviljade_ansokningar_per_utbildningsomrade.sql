SELECT
    Utbildningsområde,
    COUNT(*) AS beviljade
FROM
    applications_2025
WHERE
    beslut = 'Beviljad'
GROUP BY
    Utbildningsområde
ORDER BY
    beviljade DESC;