SELECT
    Utbildningsområde,
    COUNT(*) AS ansokningar
FROM
    applications_2025
GROUP BY
    Utbildningsområde
ORDER BY
    ansokningar DESC;