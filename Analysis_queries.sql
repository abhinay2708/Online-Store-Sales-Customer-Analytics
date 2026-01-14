# Business Problems

# 1. How is revenue changing month over month?
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(total_amount) AS monthly_revenue
FROM orders
GROUP BY month
ORDER BY month;

# 2. What is the average value per order?
SELECT 
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM orders;

# 3. Which products generate the most revenue?
SELECT 
    p.product_name,
    SUM(oi.quantity * oi.price) AS product_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY product_revenue DESC;

# 4. Which categories contribute most to sales?
SELECT 
    c.category_name,
    SUM(oi.quantity * oi.price) AS category_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY category_revenue DESC;

# 5. Who are the highest-value customers?
SELECT 
    c.full_name,
    SUM(o.total_amount) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.full_name
ORDER BY total_spent DESC;

# 6. How many customers are repeat buyers?
SELECT 
    CASE 
        WHEN order_count > 1 THEN 'Repeat Customer'
        ELSE 'One-Time Customer'
    END AS customer_type,
    COUNT(*) AS customer_count
FROM (
    SELECT customer_id, COUNT(order_id) AS order_count
    FROM orders
    GROUP BY customer_id
) t
GROUP BY customer_type;

# 7. Which cities generate the highest revenue?
SELECT 
    c.city,
    SUM(o.total_amount) AS city_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city
ORDER BY city_revenue DESC;

# 8. Which orders are above average order value?
SELECT *
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount) FROM orders
);

# 9. Which products sell the most in quantity?
SELECT 
    p.product_name,
    SUM(oi.quantity) AS total_units_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_units_sold DESC;

# 10. Which payment methods are most popular?
SELECT 
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method
ORDER BY total_transactions DESC;

# 11. Do expensive orders prefer certain payment methods?
SELECT 
    p.payment_method,
    COUNT(*) AS high_value_orders
FROM payments p
JOIN orders o ON p.order_id = o.order_id
WHERE o.total_amount > (
    SELECT AVG(total_amount) FROM orders
)
GROUP BY p.payment_method;

# 12. Which products sell a lot but earn less revenue?
SELECT 
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
HAVING units_sold > 2
ORDER BY revenue ASC;

# 13. Which categories have the lowest sales?
SELECT 
    c.category_name,
    SUM(oi.quantity * oi.price) AS category_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY category_revenue ASC;

# 14. How fast is the business growing?
WITH monthly_sales AS (
    SELECT 
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(total_amount) AS revenue
    FROM orders
    GROUP BY month
)
SELECT 
    month,
    revenue,
    revenue - LAG(revenue) OVER (ORDER BY month) AS revenue_growth
FROM monthly_sales;

# 15. Are we acquiring more customers over time?
SELECT 
    DATE_FORMAT(signup_date, '%Y-%m') AS signup_month,
    COUNT(*) AS new_customers
FROM customers
GROUP BY signup_month
ORDER BY signup_month;















