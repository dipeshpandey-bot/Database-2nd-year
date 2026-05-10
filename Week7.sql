SELECT VALUE(alias)
FROM THE(
    SELECT column_name
    FROM relational_table
    WHERE column_name =value)alias;


SELECT VALUE(i)
FROM THE(
    SELECT invoice_item
    FROM invoices
    WHERE invoice_number = 10007) i;
 

SELECT SUM(balance), dept
FROM staff
GROUP BY dept;

SELECT SUM(BALANCE), dept
FROM staffs
GROUP BY dept
HAVING AVG(BALANCE)>200;