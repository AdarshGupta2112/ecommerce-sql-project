SELECT 
    p.product_category_name,
    SUM(oi.price + oi.freight_value) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY revenue DESC;
