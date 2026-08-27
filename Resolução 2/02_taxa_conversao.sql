/*SELECT COUNT(*) FROM project2.bank
WHERE y = 'yes'
;*/

/*SELECT COUNT(*) FROM project2.bank
;*/

SELECT
    COUNT(*) AS total_assinantes,
    (
        SELECT COUNT(*)
        FROM project2.bank
    ) AS total_clientes,
    ROUND(
        COUNT(*) * 100.0 / (
            SELECT COUNT(*)
            FROM project2.bank
        ),
        2
    ) AS taxa_sucesso_pct
FROM project2.bank
WHERE
    y = 'yes';

/* 521/4521/0.1152 */