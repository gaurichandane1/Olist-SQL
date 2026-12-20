-- 1. Row counts of every table
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'product_category_name_translation', COUNT(*) FROM product_category_name_translation;

-- 2. Duplicate order_ids (should return 0 rows)
SELECT order_id, COUNT(*) AS cnt
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 3. Order status distribution
SELECT order_status,
       COUNT(*) AS orders,
       ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER (), 2) AS pct
FROM orders
GROUP BY order_status
ORDER BY orders DESC;

-- 4. NULL checks on the delivery dates
SELECT SUM(order_approved_at IS NULL)               AS null_approved,
       SUM(order_delivered_carrier_date IS NULL)    AS null_carrier,
       SUM(order_delivered_customer_date IS NULL)   AS null_delivered
FROM orders;

-- 5. Delivered orders that still have no delivery date (data issue)
SELECT COUNT(*) AS delivered_without_date
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NULL;

-- 6. Orders that have no items (cannot be used for revenue)
SELECT COUNT(*) AS orders_without_items
FROM orders o
LEFT JOIN order_items oi ON o.order_id = oi.order_id
WHERE oi.order_id IS NULL;

-- 7. Orders whose customer is missing in customers (should be 0)
SELECT COUNT(*) AS orphan_orders
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 8. Products with a missing category
SELECT COUNT(*) AS products_without_category
FROM products
WHERE product_category_name IS NULL OR product_category_name = '';

-- 9. Product categories that have no English translation
SELECT DISTINCT p.product_category_name
FROM products p
LEFT JOIN product_category_name_translation t
       ON p.product_category_name = t.product_category_name
WHERE t.product_category_name IS NULL
  AND p.product_category_name IS NOT NULL;
  
  -- 10. Price and payment sanity checks
SELECT MIN(price) AS min_price, MAX(price) AS max_price, ROUND(AVG(price), 2) AS avg_price
FROM order_items;

SELECT COUNT(*) AS zero_payments
FROM order_payments
WHERE payment_value = 0;
  
-- 11. Reviews: same order reviewed more than once
SELECT COUNT(*) AS orders_with_multiple_reviews
FROM (
    SELECT order_id
    FROM order_reviews
    GROUP BY order_id
    HAVING COUNT(*) > 1
) t;


