-- Ecommerce profit analysis (Nebula)
-- Author: Amaan Shaikh | Portfolio/demo project
-- Data: demo orders only. Shopify, Amazon and eBay are modelled channels;
-- no real store, marketplace or employer results are claimed.
-- Assumes orders(order_id, order_date, channel, product, quantity,
--   gross_sales, discounts, refunds, cogs, channel_fees, payment_fees,
--   fulfilment_cost, advertising_cost)

-- 1) Profit waterfall by channel
WITH channel_totals AS (
    SELECT
        channel,
        COUNT(DISTINCT order_id) AS orders,
        SUM(gross_sales) AS gross_sales,
        SUM(discounts + refunds) AS discounts_and_refunds,
        SUM(gross_sales - discounts - refunds) AS net_revenue,
        SUM(cogs) AS cogs,
        SUM(channel_fees + payment_fees) AS fees,
        SUM(fulfilment_cost) AS fulfilment,
        SUM(advertising_cost) AS advertising
    FROM orders
    GROUP BY channel
)
SELECT
    *,
    net_revenue - cogs - fees - fulfilment - advertising AS contribution_profit,
    (net_revenue - cogs - fees - fulfilment - advertising)
        / NULLIF(net_revenue, 0) AS contribution_margin
FROM channel_totals
ORDER BY contribution_profit DESC;

-- 2) Product profitability: revenue leaders can be profit laggards
SELECT
    channel, product,
    COUNT(DISTINCT order_id) AS orders,
    SUM(gross_sales - discounts - refunds) AS net_revenue,
    SUM(gross_sales - discounts - refunds - cogs - channel_fees
        - payment_fees - fulfilment_cost - advertising_cost) AS contribution_profit
FROM orders
GROUP BY channel, product
HAVING COUNT(DISTINCT order_id) >= 20
ORDER BY contribution_profit ASC;

-- 3) Return/refund burden by channel
SELECT
    channel,
    SUM(refunds) / NULLIF(SUM(gross_sales), 0) AS refund_rate,
    SUM(advertising_cost) / NULLIF(SUM(gross_sales - discounts - refunds), 0)
        AS advertising_to_net_revenue
FROM orders
GROUP BY channel
ORDER BY refund_rate DESC;

-- 4) Monthly channel trend (adapt DATE_TRUNC to your SQL dialect)
SELECT
    DATE_TRUNC('month', order_date) AS month_start,
    channel,
    SUM(gross_sales - discounts - refunds) AS net_revenue,
    SUM(gross_sales - discounts - refunds - cogs - channel_fees
        - payment_fees - fulfilment_cost - advertising_cost) AS contribution_profit
FROM orders
GROUP BY DATE_TRUNC('month', order_date), channel
ORDER BY month_start, channel;
