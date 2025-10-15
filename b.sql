/*
Enter your query below.
Please append a semicolon ";" at the end of the query
*/

SELECT
c.customer_name,
CAST(SUM(i.total_price) as DECIMAL(20, 6)) total_spent
FROM customer c
LEFT JOIN invoice i on i.customer_id = c.id
GROUP BY 1
HAVING SUM(i.total_price) <= 0.25 * (
    SELECT AVG(total_inv)
    FROM (
        SELECT SUM(total_price) total_inv
        FROM invoice
        GROUP BY customer_id
    ) as t
)
ORDER BY total_spent desc