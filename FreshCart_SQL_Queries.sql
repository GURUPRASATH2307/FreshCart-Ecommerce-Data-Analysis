-- Query 1 - Orders by Delivery Status
SELECT
    delivery_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY delivery_status
ORDER BY total_orders DESC;;

-- Query 2 - Monthly Revenue and Profit
SELECT
    strftime('%Y-%m', order_date) AS month,

    ROUND(SUM(
        CASE
            WHEN delivery_status = 'Delivered'
            THEN quantity * unit_price *
                 (1 - discount_pct / 100.0)
            ELSE 0
        END
    ), 2) AS delivered_revenue,

    ROUND(SUM(
        CASE
            WHEN delivery_status = 'Delivered'
            THEN quantity * (
                unit_price * (1 - discount_pct / 100.0)
                - cost_price
            )
            ELSE 0
        END
    ), 2) AS delivered_profit

FROM orders
JOIN products USING (product_name)
GROUP BY month
ORDER BY month;;

-- Query 3 - Revenue and Profit by Category
SELECT
    orders.category AS category,

    COUNT(*) AS total_orders,

    SUM(
        CASE WHEN orders.delivery_status = 'Delivered'
        THEN 1 ELSE 0 END
    ) AS delivered_orders,

    ROUND(SUM(
        CASE WHEN orders.delivery_status = 'Delivered'
        THEN orders.quantity * orders.unit_price *
             (1 - orders.discount_pct / 100.0)
        ELSE 0 END
    ), 2) AS revenue,

    ROUND(SUM(
        CASE WHEN orders.delivery_status = 'Delivered'
        THEN orders.quantity * (
            orders.unit_price * (1 - orders.discount_pct / 100.0)
            - products.cost_price
        )
        ELSE 0 END
    ), 2) AS profit

FROM orders
JOIN products
ON orders.product_name = products.product_name

GROUP BY orders.category
ORDER BY revenue DESC;;

-- Query 4 - Cancellation Rate by City
SELECT
    city,
    COUNT(*) AS total_orders,

    SUM(
        CASE WHEN delivery_status = 'Cancelled'
        THEN 1 ELSE 0 END
    ) AS cancelled_orders,

    ROUND(
        100.0 * SUM(
            CASE WHEN delivery_status = 'Cancelled'
            THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS cancellation_rate_pct

FROM orders
GROUP BY city
ORDER BY cancellation_rate_pct DESC;;

-- Query 5 - Top 10 Products
SELECT
    orders.product_name,

    SUM(orders.quantity) AS total_quantity,

    ROUND(SUM(
        orders.quantity * orders.unit_price *
        (1 - orders.discount_pct / 100.0)
    ), 2) AS total_revenue,

    ROUND(SUM(
        orders.quantity * (
            orders.unit_price * (1 - orders.discount_pct / 100.0)
            - products.cost_price
        )
    ), 2) AS total_profit

FROM orders
JOIN products
ON orders.product_name = products.product_name

WHERE orders.delivery_status = 'Delivered'

GROUP BY orders.product_name
ORDER BY total_revenue DESC
LIMIT 10;;

-- Query 6 - Payment Mode Distribution
SELECT
    payment_mode,
    COUNT(*) AS total_orders,

    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM orders), 2
    ) AS percentage

FROM orders
GROUP BY payment_mode
ORDER BY total_orders DESC;;

