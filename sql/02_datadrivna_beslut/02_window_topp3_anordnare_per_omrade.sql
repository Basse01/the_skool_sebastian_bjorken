/*
Question: Which 3 education providers received the most approved seats in each field?
Technique: Window function (ROW_NUMBER() OVER PARTITION BY)
Why it matters for The Skool: Knowing who dominates each field shows who The Skool competes with for approved seats,
and whose successful applications are worth learning from.
 */
WITH
    platser_per_anordnare AS (
        SELECT
            Utbildningsområde,
            "Utbildningsanordnare administrativ enhet" AS anordnare,
            SUM("Beviljade platser totalt") AS beviljade_platser
        FROM
            applications_2025
        WHERE
            Beslut = 'Beviljad'
        GROUP BY
            Utbildningsområde,
            anordnare
    ),
    rankade AS (
        SELECT
            *,
            ROW_NUMBER() OVER (
                PARTITION BY
                    Utbildningsområde
                ORDER BY
                    beviljade_platser DESC,
                    anordnare
            ) AS placering
        FROM
            platser_per_anordnare
    )
SELECT
    Utbildningsområde,
    placering,
    anordnare,
    beviljade_platser
FROM
    rankade
WHERE
    placering <= 3
ORDER BY
    Utbildningsområde,
    placering;