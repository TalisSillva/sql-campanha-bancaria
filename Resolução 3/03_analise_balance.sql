SELECT
	y,
    COUNT(*) AS qtd_clientes,
    AVG(balance) AS avg_balance,
    stddev(balance) AS std_balance,
    MIN(balance) AS min_balance,
    MAX(balance) AS max_balance
    FROM project2.bank
    GROUP BY y
    ;
    
    /*Exemplo para levar no excel e fazer bloxplot
    SELECT y, balance
    FROM project2.bank
    */