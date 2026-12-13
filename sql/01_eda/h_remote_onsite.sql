SELECT
    Utbildningsområde,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN Studieform = 'Distans' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        1
    ) AS på_distans,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN Studieform = 'Bunden' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        1
    ) AS på_plats
FROM
    applications_2025
GROUP BY
    Utbildningsområde
ORDER BY
    på_distans DESC;