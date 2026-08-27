SELECT * FROM project2.bank
WHERE job = 'unknown' 
OR contact = 'unknown' 
OR education = 'unknown' 
OR poutcome = 'unknown'
LIMIT 10;