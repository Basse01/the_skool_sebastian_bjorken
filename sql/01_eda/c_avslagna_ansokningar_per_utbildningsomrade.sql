-- 'Återkallad' (1 application, withdrawn) is not counted as a rejection
SELECT
    Utbildningsområde,
    COUNT(*) AS avslagna
FROM
    applications_2025
WHERE
    beslut = 'Avslag'
GROUP BY
    Utbildningsområde
ORDER BY
    avslagna DESC;