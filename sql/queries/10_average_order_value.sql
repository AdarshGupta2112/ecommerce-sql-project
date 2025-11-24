SELECT 
    SUM(price + freight_value) / COUNT(DISTINCT order_id) AS avg_order_value
FROM order_items;
