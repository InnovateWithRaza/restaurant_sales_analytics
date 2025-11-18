use `restaurant_sales_analysis`;

-- 1. Monthly Revenue

SELECT DATE_FORMAT(order_date,'%Y-%M') as Month,Sum(total_amount) as Total_Revenue
FROM orders GROUP BY Month ORDER BY TOTAL_REVENUE DESC;

-- 2. Day-of-Week Performance

SELECT 
    DAYNAME(order_date) AS day_name,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY day_name
ORDER BY total_orders DESC;

-- 3. Top Selling Item (by Quantity)

SELECT 
    mi.item_name,
    SUM(oi.quantity) AS total_qty
FROM order_items oi
JOIN menu_items mi ON oi.item_id = mi.item_id
GROUP BY mi.item_name
ORDER BY total_qty DESC;

-- 4. Employee Performance Analysis

SELECT emp_id,COUNT(order_id) as total_orders
FROM orders GROUP BY emp_id
ORDER BY total_orders DESC;

-- 4. Item-Level Revenue
 
 SELECT 
    mi.item_name,
    SUM(oi.line_total) AS revenue_generated
FROM order_items oi
JOIN menu_items mi ON oi.item_id = mi.item_id
GROUP BY mi.item_name
ORDER BY revenue_generated DESC;

-- 5. Best Category Overall

SELECT 
    mi.category,
    SUM(oi.quantity) AS total_qty
FROM order_items oi
JOIN menu_items mi ON oi.item_id = mi.item_id
GROUP BY mi.category
ORDER BY total_qty DESC;

-- 6. Category-wise Revenue

SELECT 
    mi.category,
    SUM(oi.quantity) AS qty_sold,
    SUM(oi.line_total) AS revenue
FROM order_items oi
JOIN menu_items mi ON mi.item_id = oi.item_id
GROUP BY mi.category
ORDER BY revenue DESC;

-- 7. Employee Performance (Order Count)

SELECT 
    emp_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY emp_id
ORDER BY total_orders DESC;

-- 8. Employee Driving Highest Revenue

SELECT 
    e.emp_id,
    e.emp_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_revenue_generated,
    ROUND(AVG(o.total_amount), 2) AS avg_order_value
FROM orders o
JOIN employees e ON e.emp_id = o.emp_id
GROUP BY e.emp_id, e.emp_name
ORDER BY total_revenue_generated DESC
LIMIT 1;

-- 9. Channel Performance

SELECT 
    c.channel_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_revenue
FROM orders o
JOIN channels c ON o.channel_id = c.channel_id
GROUP BY c.channel_name
ORDER BY total_orders DESC;

-- 10. Average Order Value

SELECT 
    ROUND(AVG(total_amount),2) AS avg_order_value 
FROM orders;

-- 11. Repeat Customers

SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM orders o 
JOIN customers c ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;

-- 12. City-wise Revenue

SELECT 
    c.city,
    SUM(o.total_amount) AS revenue
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY revenue DESC;

-- 13. Revenue Contribution by Month (%)

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    ROUND(
        SUM(total_amount) / (SELECT SUM(total_amount) FROM orders) * 100,
        2
    ) AS percent_contribution
FROM orders
GROUP BY month
ORDER BY percent_contribution DESC;

-- 14. High Value Orders ( > ₹800 )

SELECT *
FROM orders
WHERE total_amount > 800
ORDER BY total_amount DESC;

-- 15. Most Profitable Item

SELECT 
    m.item_name,
    SUM(oi.line_total) AS total_revenue
FROM order_items oi
JOIN menu_items m ON m.item_id = oi.item_id
GROUP BY m.item_name
ORDER BY total_revenue DESC
LIMIT 1;






