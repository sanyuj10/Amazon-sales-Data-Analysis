# Indian E-commerce Analytics Dataset — Data Dictionary

## Project context
Synthetic Indian e-commerce marketplace data for an end-to-end Data Analyst portfolio project. It is inspired by the earlier Amazon-style dataset discussion (product categories, prices, discounts and ratings), but is not Amazon data and contains no real customer records.

## Coverage and scale
- Business dates: 2021–2025 (five complete calendar years)
- Currency: INR
- 200,000 base orders; raw orders file includes intentionally injected duplicate rows
- 50,000 synthetic customers
- 2,000 products across 12 categories and multiple subcategories
- 50 Indian cities
- 8 delivery partners and 12 warehouse identifiers
- The CSVs are intentionally UNcleaned raw data.

## Files and grain
| File | Grain | Primary key | Foreign keys |
|---|---|---|---|
| customers.csv | One row/customer | customer_id | — |
| products.csv | One row/product | product_id | — |
| orders.csv | One row/order | order_id | customer_id |
| order_items.csv | One row/order line | order_item_id | order_id, product_id |
| payments.csv | One payment/order | payment_id | order_id |
| shipping.csv | One shipment/order where applicable | shipment_id | order_id, warehouse_id |
| returns.csv | One return event | return_id | order_id, product_id |
| inventory.csv | Product/warehouse snapshot | inventory_id | product_id, warehouse_id |

## Suggested relationships
- customers.customer_id 1 → many orders.customer_id
- orders.order_id 1 → many order_items.order_id
- products.product_id 1 → many order_items.product_id
- orders.order_id 1 → 0/1 payments.order_id in the intended base design (raw duplicates are injected)
- orders.order_id 1 → 0/1 shipping.order_id in the intended base design (raw duplicates are injected)
- orders.order_id 1 → 0/many returns.order_id
- products.product_id 1 → many inventory.product_id

## Key columns
- customers: customer_id, customer_name, gender, age, city, state, registration_date, initial_segment.
- products: product_id, product_name, category, subcategory, brand, actual_price_inr, unit_cost_inr, list_discount_pct, launch_date, catalog_rating, catalog_rating_count, product_status.
- orders: order_id, customer_id, order_date, order_status, sales_channel, order_value_inr, device_type.
- order_items: order_item_id, order_id, product_id, quantity, listed_unit_price_inr, discount_pct, selling_unit_price_inr, line_total_inr.
- payments: payment_id, order_id, payment_date, payment_method, order_amount_inr, amount_paid_inr, payment_status.
- shipping: shipment_id, order_id, delivery_partner, warehouse_id, dispatch_date, expected_delivery_date, actual_delivery_date, delivery_days, shipping_cost_inr, delivery_status.
- returns: return_id, order_id, product_id, order_date, return_date, return_reason, refund_amount_inr, return_status.
- inventory: inventory_id, product_id, warehouse_id, snapshot_date, available_units, reorder_level, stock_status.

## Intentional raw-data quality issues
- Duplicate rows injected into orders, order_items, payments, shipping and returns.
- Missing values in selected columns.
- Inconsistent text casing and whitespace in customers/products.
- Invalid ages, negative prices/quantities/refunds/shipping costs/stock values.
- Malformed dates and impossible shipping/return date sequences.
- Non-numeric values in numeric fields.
- A small number of orphan product IDs in order_items.
- A few payment amounts exceed order amounts.
- Do not automatically delete every unusual record. Profile, validate and decide whether to correct, impute, quarantine or exclude each issue.

## Business patterns included
- Order volume grows year over year, with stronger growth in later years.
- Monthly demand is seasonally weighted, including a higher November/December period and selected Indian festive-sale months.
- Category-specific price bands, discounts and product mix.
- Product costs, discounts, shipping, payment status, returns and delivery performance support profitability and operations analysis.
- Sales/order data is synthetic and intended for practice, not forecasting real market demand.

## Modelling cautions
- Build a proper Date dimension in Power BI (or SQL) for year/month/quarter analysis.
- Treat order_items as the line-level sales fact. Do not sum order_value_inr after joining orders to multiple order lines, or it will be duplicated.
- Payments and shipping are separate facts/related tables; avoid fan-out double counting when joining multiple one-to-many tables.
- Inventory is a single snapshot dated 2025-12-31, not historical daily inventory.
- Product ratings are synthetic catalogue-level summaries, not individual review records.
- Reconcile order header values to summed line totals after cleaning.
- State clearly in the portfolio that the dataset is synthetic.
