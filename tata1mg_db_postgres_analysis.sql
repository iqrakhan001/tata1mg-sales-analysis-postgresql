-- 1) total orders, delivered orders, revenue and avg order value of Oct 2026:

SELECT * FROM orders;
SELECT count(order_id) Total_orders FROM orders
WHERE 
order_datetime >= '2026-10-01' and order_datetime < '2026-11-1';

SELECT count(order_id) Delivered_orders FROM orders 
WHERE
order_status = 'Delivered'
and 
order_datetime >= '2026-10-01' and order_datetime < '2026-11-1';

SELECT sum(order_value) Revenue FROM orders
WHERE
order_status = 'Delivered'
and order_datetime >= '2026-10-01' and order_datetime < '2026-11-1';

SELECT round(avg(order_value),2) AOV FROM orders 
WHERE
order_datetime >= '2026-10-01' and order_datetime < '2026-11-1';


-- 2) top 10 cities by total orders, their % share by total orders:

SELECT * FROM customers ;
SELECT * FROM cities ; 
SELECT * FROM orders;

SELECT cities.city_name,
	count(orders.order_id) AS total_orders,
	concat(round(count(orders.order_id)*100.0/ (SELECT count(order_id) FROM orders), 2),'%') AS percent_contri
FROM cities JOIN customers
	on cities.city_id = customers.city_id
JOIN orders
	on customers.customer_id = orders.customer_id
GROUP BY cities.city_name
	ORDER BY total_orders desc LIMIT 10;


-- 3) for each express city find % of express orders delivered after 60 min:

select * from orders;

WITH cte1 AS (SELECT cities.city_name, 
round(EXTRACT(EPOCH FROM (delivered_datetime - order_datetime))/60, 0) AS minutes_taken
FROM cities JOIN customers
	USING(city_id)
JOIN orders
	USING(customer_id)
WHERE orders.delivery_type = 'Express')
SELECT city_name,
	count(minutes_taken) as express_orders,
	round(sum(CASE WHEN minutes_taken > 60 THEN 1 ELSE 0 END)*100.00/ count(minutes_taken), 2) AS percent_of_late_del FROM cte1 
GROUP BY city_name
ORDER BY percent_of_late_del desc;


-- 4) compare fever and cold sales in sept-oct 2026 with sept-oct 2025 by region wit Yr ovr yr growth %:

SELECT * FROM products;
SELECT * FROM order_items;

WITH cte1 AS (SELECT cities.region,
	orders.order_datetime,
	order_items.quantity * order_items.unit_price  AS sales
FROM cities
JOIN customers
	using(city_id)
JOIN orders
	using(customer_id)
JOIN order_items
	using(order_id)
JOIN products
	using(product_id)
WHERE products.category = 'Fever & Cold'
	AND order_items.item_status = 'Fulfilled'
	AND orders.order_status = 'Delivered'),
	
CTE2025 AS (SELECT region,
	sum(sales) AS "sales_25"
	FROM cte1
	WHERE order_datetime >= '2025-09-01' AND order_datetime <= '2025-10-31'
GROUP BY region),

CTE2026 AS (SELECT region,
	sum(sales) AS "sales_26"
	FROM cte1
	WHERE order_datetime >= '2026-09-01' AND order_datetime <= '2026-10-31'
GROUP BY region)

SELECT CTE2025.region, CTE2025.sales_25, CTE2026.sales_26,
round(((CTE2026.sales_26 - CTE2025.sales_25) / CTE2025.sales_25)*100, 2) AS yoy_growth
FROM CTE2025
JOIN CTE2026
	USING(region)
	ORDER BY yoy_growth desc;


