-- =====================================================
-- AMAZON RETAIL BUSINESS INTELLIGENCE ANALYSIS
-- Database: amazon_retail
-- Purpose: Analyse sales, customers, payments,
-- shipping, returns and inventory.
-- =====================================================


-- 1. OVERALL SALES KPIs
-- Total Revenue, Orders, Average Order Value and Units Sold

SELECT
    ROUND(SUM(line_total_inr), 2) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(line_total_inr) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS average_order_value,
    SUM(quantity) AS total_units_sold
FROM order_items;

-- =====================================================
-- 2. YEARLY SALES ANALYSIS
-- Analyse annual revenue, orders and units sold
-- =====================================================

SELECT
    EXTRACT(YEAR FROM o.order_date) AS sales_year,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.line_total_inr), 2) AS total_revenue,
    SUM(oi.quantity) AS total_units_sold
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_date IS NOT NULL
GROUP BY EXTRACT(YEAR FROM o.order_date)
ORDER BY sales_year;

-- =====================================================
-- 3. YEAR-OVER-YEAR REVENUE GROWTH
-- Calculate annual revenue growth percentage
-- =====================================================

WITH yearly_sales AS (
    SELECT
        EXTRACT(YEAR FROM o.order_date) AS sales_year,
        SUM(oi.line_total_inr) AS total_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_date IS NOT NULL
    GROUP BY EXTRACT(YEAR FROM o.order_date)
)

SELECT
    sales_year,
    ROUND(total_revenue, 2) AS total_revenue,
    ROUND(
        (
            (total_revenue - LAG(total_revenue) OVER (ORDER BY sales_year))
            / NULLIF(
                LAG(total_revenue) OVER (ORDER BY sales_year), 0
            )
        ) * 100,
        2
    ) AS yoy_growth_percentage
FROM yearly_sales
ORDER BY sales_year;

-- =====================================================
-- 4. CATEGORY-WISE SALES ANALYSIS
-- Compare revenue, orders and units across categories
-- =====================================================

SELECT
    p.category,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.line_total_inr), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- =====================================================
-- 5. TOP 10 PRODUCTS BY REVENUE
-- Identify the highest revenue-generating products
-- =====================================================

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.line_total_inr), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY total_revenue DESC
LIMIT 10;


-- =====================================================
-- 6. TOP 10 CUSTOMERS BY REVENUE
-- Identify customers contributing the highest revenue
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    c.initial_segment,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total_inr), 2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name,
    c.city,
    c.initial_segment
HAVING SUM(oi.line_total_inr) IS NOT NULL
ORDER BY total_revenue DESC
LIMIT 10;

-- =====================================================
-- 7. CUSTOMER SEGMENT ANALYSIS
-- Compare revenue and orders across customer segments
-- =====================================================

SELECT
    c.initial_segment AS customer_segment,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total_inr), 2) AS total_revenue,
    ROUND(
        SUM(oi.line_total_inr) * 100.0 /
        SUM(SUM(oi.line_total_inr)) OVER (),
        2
    ) AS revenue_contribution_percentage
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.initial_segment
ORDER BY total_revenue DESC;

-- =====================================================
-- 8. PAYMENT METHOD ANALYSIS
-- Analyse transactions and payment amounts by method
-- =====================================================

SELECT
    COALESCE(payment_method, 'Unknown') AS payment_method,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE payment_status = 'Paid'
    ) AS successful_transactions,
    ROUND(SUM(amount_paid_inr), 2) AS total_amount_paid
FROM payments
GROUP BY COALESCE(payment_method, 'Unknown')
ORDER BY total_amount_paid DESC;

-- =====================================================
-- 9. PAYMENT SUCCESS RATE
-- Calculate successful payment percentage by method
-- =====================================================

SELECT
    COALESCE(payment_method, 'Unknown') AS payment_method,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE payment_status = 'Paid'
    ) AS successful_transactions,
    ROUND(
        COUNT(*) FILTER (
            WHERE payment_status = 'Paid'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS success_rate_percentage
FROM payments
GROUP BY COALESCE(payment_method, 'Unknown')
ORDER BY success_rate_percentage DESC;

-- =====================================================
-- 10. DELIVERY PARTNER PERFORMANCE
-- Compare average delivery time and shipping cost
-- =====================================================

SELECT
    COALESCE(delivery_partner, 'Unknown') AS delivery_partner,
    COUNT(*) AS total_shipments,
    ROUND(AVG(delivery_days), 2) AS average_delivery_days,
    ROUND(AVG(shipping_cost_inr), 2) AS average_shipping_cost
FROM shipping
GROUP BY COALESCE(delivery_partner, 'Unknown')
ORDER BY average_delivery_days ASC;

-- =====================================================
-- 11. DELIVERY STATUS ANALYSIS
-- Analyse on-time and delayed shipments
-- =====================================================

SELECT
    delivery_status,
    COUNT(*) AS total_shipments,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS shipment_percentage
FROM shipping
GROUP BY delivery_status
ORDER BY total_shipments DESC;

-- =====================================================
-- 12. RETURN REASON ANALYSIS
-- Identify common return reasons and refund amounts
-- =====================================================

SELECT
    COALESCE(return_reason, 'Not Specified') AS return_reason,
    COUNT(*) AS total_returns,
    ROUND(SUM(refund_amount_inr), 2) AS total_refund_amount
FROM returns
GROUP BY COALESCE(return_reason, 'Not Specified')
ORDER BY total_returns DESC;

-- =====================================================
-- 13. RETURN STATUS ANALYSIS
-- Analyse approved, pending and rejected returns
-- =====================================================

SELECT
    return_status,
    COUNT(*) AS total_returns,
    ROUND(SUM(refund_amount_inr), 2) AS recorded_refund_amount,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS return_percentage
FROM returns
GROUP BY return_status
ORDER BY total_returns DESC;

-- =====================================================
-- 14. INVENTORY STATUS ANALYSIS
-- Analyse available stock by inventory status
-- =====================================================

SELECT
    stock_status,
    COUNT(*) AS total_products,
    SUM(available_units) AS total_available_units,
    ROUND(AVG(available_units), 2) AS average_available_units
FROM inventory
GROUP BY stock_status
ORDER BY total_products DESC;

-- =====================================================
-- 15. INVENTORY DATA CONSISTENCY CHECK
-- Compare stock status with actual available units
-- =====================================================

SELECT
    stock_status,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (
        WHERE available_units = 0
    ) AS zero_stock_records,
    COUNT(*) FILTER (
        WHERE available_units > 0
    ) AS positive_stock_records,
    COUNT(*) FILTER (
        WHERE available_units IS NULL
    ) AS missing_stock_records
FROM inventory
GROUP BY stock_status
ORDER BY stock_status;

-- =====================================================
-- 16. PRODUCTS REQUIRING REPLENISHMENT
-- Identify products at or below their reorder level
-- =====================================================

SELECT
    product_id,
    warehouse_id,
    available_units,
    reorder_level,
    stock_status
FROM inventory
WHERE available_units IS NOT NULL
  AND available_units <= reorder_level
ORDER BY available_units ASC;

-- =====================================================
-- 17. WAREHOUSE-WISE REPLENISHMENT ANALYSIS
-- Compare replenishment requirements across warehouses
-- =====================================================

SELECT
    warehouse_id,
    COUNT(*) AS products_to_reorder,
    COUNT(*) FILTER (
        WHERE available_units = 0
    ) AS out_of_stock_products,
    SUM(reorder_level - available_units) AS replenishment_gap
FROM inventory
WHERE available_units IS NOT NULL
  AND available_units <= reorder_level
GROUP BY warehouse_id
ORDER BY replenishment_gap DESC;