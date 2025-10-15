/*
Enter your query below.
Please append a semicolon ";" at the end of the query
*/

SELECT
sku,
product_name
FROM product
WHERE id NOT IN (SELECT product_id from invoice_item)
ORDER BY sku