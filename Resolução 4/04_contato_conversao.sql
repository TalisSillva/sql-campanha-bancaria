SELECT
    contact,
    COUNT(*) AS total_contatos,
    SUM(
        CASE
            WHEN y = 'yes' THEN 1
            ELSE 0
        END
    ) AS conversoes,
    ROUND(
        AVG(
            CASE
                WHEN y = 'yes' THEN 100.0
                ELSE 0.0
            END
        ),
        2
    ) AS taxa_conversao_pct
FROM project2.bank
GROUP BY
    contact;