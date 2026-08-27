/*IDADE
SELECT y, AVG(age) AS avg_age, STDDEV(age) AS std_age
FROM project2.bank
GROUP BY y;
*/

/*CASAS
SELECT y,
	SUM(CASE WHEN housing = 'yes' THEN 1 ELSE 0 END) AS perc_housing FROM project2.bank
    GROUP BY y;
    */

/* Estado_civil forma 1
 SELECT 
	y,
    AVG(CASE WHEN marital = 'married' THEN 1 ELSE 0 END) AS marital_married,
    AVG(CASE WHEN marital = 'single' THEN 1 ELSE 0 END) AS marital_single,
    AVG(CASE WHEN marital = 'divorced' THEN 1 ELSE 0 END) AS marital_divorced
FROM project2.bank
GROUP BY y; */

/*Estado civil forma 2
SELECT 
	marital,
    AVG(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS y_yes,
    AVG(CASE WHEN y = 'no' THEN 1 ELSE 0 END) AS y_no
FROM project2.bank
GROUP BY marital;
*/
