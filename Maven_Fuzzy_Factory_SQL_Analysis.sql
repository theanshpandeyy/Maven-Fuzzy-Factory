use maven_factory;

-- Business Problem 1- Monthly Sessions, Orders & Conversion Rate Trend
SELECT
    DATE_FORMAT(ws.created_at, '%Y-%m') AS month,
	COUNT(DISTINCT ws.website_session_id) AS total_sessions,
	COUNT(DISTINCT o.order_id) AS total_orders,
	COUNT(DISTINCT o.website_session_id) AS ordered_sessions,
	ROUND(
			COUNT(DISTINCT o.website_session_id)
			/ COUNT(DISTINCT ws.website_session_id) * 100,
			2) AS conversion_rate
	FROM website_sessions ws
	LEFT JOIN orders o
		ON ws.website_session_id = o.website_session_id
	GROUP BY DATE_FORMAT(ws.created_at, '%Y-%m')
	ORDER BY month;
    
-- Business Problem 2 - Marketing Channel & Campaign Performance
-- Traffic Source Performance
SELECT
COALESCE(ws.utm_source, 'Unknown') AS utm_source,
COUNT(DISTINCT ws.website_session_id) AS total_sessions,
COUNT(DISTINCT o.website_session_id) AS ordered_sessions,
COUNT(DISTINCT o.order_id) AS total_orders,
ROUND(COUNT(DISTINCT o.website_session_id)/ 
COUNT(DISTINCT ws.website_session_id) * 100,2) AS CVR
FROM website_sessions ws
LEFT JOIN orders o ON ws.website_session_id = o.website_session_id
GROUP BY COALESCE(ws.utm_source, 'Unknown');

-- Campaign Performance
SELECT
COALESCE(ws.utm_campaign, 'Unknown') AS utm_campaign,
COUNT(DISTINCT ws.website_session_id) AS total_sessions,
COUNT(DISTINCT o.website_session_id) AS ordered_sessions,
COUNT(DISTINCT o.order_id) AS total_orders,
ROUND(COUNT(DISTINCT o.website_session_id)/ 
COUNT(DISTINCT ws.website_session_id) * 100,2) AS CVR
FROM website_sessions ws
LEFT JOIN orders o ON ws.website_session_id = o.website_session_id
GROUP BY COALESCE(ws.utm_campaign, 'Unknown');

-- HTTP Referrer Performance
SELECT
COALESCE(ws.http_referer, 'Unknown') AS http_referer,
COUNT(DISTINCT ws.website_session_id) AS total_sessions,
COUNT(DISTINCT o.website_session_id) AS ordered_sessions,
COUNT(DISTINCT o.order_id) AS total_orders,
ROUND(COUNT(DISTINCT o.website_session_id)/
COUNT(DISTINCT ws.website_session_id) * 100,2) AS CVR
FROM website_sessions ws
LEFT JOIN orders o ON ws.website_session_id = o.website_session_id
GROUP BY COALESCE(ws.http_referer, 'Unknown');

-- Business Problem 3 - Desktop vs Mobile Conversion Performance
SELECT
ws.device_type,
COUNT(DISTINCT ws.website_session_id) AS total_sessions,
COUNT(DISTINCT o.website_session_id) AS ordered_sessions,
COUNT(DISTINCT o.order_id) AS total_orders,
ROUND(COUNT(DISTINCT o.website_session_id)/
COUNT(DISTINCT ws.website_session_id) * 100,2) AS CVR
FROM website_sessions ws
LEFT JOIN orders o ON ws.website_session_id = o.website_session_id
GROUP BY ws.device_type;

-- Business Problem 4 - Website Conversion Funnel & Checkout Drop-offs
-- Pageview Distribution
SELECT pageview_url,
COUNT(DISTINCT website_pageview_id) AS total_pageviews
FROM website_pageviews
GROUP BY pageview_url
ORDER BY total_pageviews DESC;
-- Session-Level Funnel Counts
-- Count unique sessions reaching each funnel stage.
-- Products Page
SELECT
    COUNT(DISTINCT website_session_id) AS total_sessions
FROM website_pageviews
WHERE pageview_url = '/products';
-- Cart Page
SELECT
    COUNT(DISTINCT website_session_id) AS total_cart_sessions
FROM website_pageviews
WHERE pageview_url = '/cart';
-- Shipping Page
SELECT
    COUNT(DISTINCT website_session_id) AS total_shipping_sessions
FROM website_pageviews
WHERE pageview_url = '/shipping';
-- Billing Pages
-- Both billing URLs represent the same funnel stage.
SELECT
    COUNT(DISTINCT website_session_id) AS total_sessions
FROM website_pageviews
WHERE pageview_url IN ('/billing', '/billing-2');
-- Order Confirmation Page
SELECT
    COUNT(DISTINCT website_session_id) AS total_sessions
FROM website_pageviews
WHERE pageview_url = '/thank-you-for-your-order';

-- Session Journey Validation
-- Overall pageview sequence
SELECT website_session_id,pageview_url,created_at
FROM website_pageviews
ORDER BY created_at ASC;
-- Session 20 Journey
SELECT
website_session_id,pageview_url,created_at
FROM website_pageviews
WHERE website_session_id = 20
ORDER BY created_at ASC;
-- Session 6 Journey 
SELECT website_session_id,pageview_url,created_at
FROM website_pageviews
WHERE website_session_id = 6
ORDER BY created_at ASC;

-- Stage-wise First Timestamp
WITH products AS (
    SELECT
        website_session_id,
        MIN(created_at) AS products_time
    FROM website_pageviews
    WHERE pageview_url = '/products'
    GROUP BY website_session_id
),
cart AS (
    SELECT
        website_session_id,
        MIN(created_at) AS cart_time
    FROM website_pageviews
    WHERE pageview_url = '/cart'
    GROUP BY website_session_id
),
shipping AS (
    SELECT
        website_session_id,
        MIN(created_at) AS shipping_time
    FROM website_pageviews
    WHERE pageview_url = '/shipping'
    GROUP BY website_session_id
),
billing AS (
    SELECT
        website_session_id,
        MIN(created_at) AS billing_time
    FROM website_pageviews
    WHERE pageview_url IN ('/billing', '/billing-2')
    GROUP BY website_session_id
),
confirmation AS (
    SELECT
        website_session_id,
        MIN(created_at) AS confirmation_time
    FROM website_pageviews
    WHERE pageview_url = '/thank-you-for-your-order'
    GROUP BY website_session_id
)
SELECT
p.website_session_id,p.products_time,c.cart_time,s.shipping_time,
b.billing_time,cf.confirmation_time
FROM products p
LEFT JOIN cart c ON p.website_session_id = c.website_session_id
LEFT JOIN shipping s ON p.website_session_id = s.website_session_id
LEFT JOIN billing b ON p.website_session_id = b.website_session_id
LEFT JOIN confirmation cf ON p.website_session_id = cf.website_session_id
ORDER BY p.website_session_id;

-- Sequential Funnel Conversion & Drop-off
WITH products AS (
SELECT
website_session_id,
MIN(created_at) AS products_time
FROM website_pageviews
WHERE pageview_url = '/products'
GROUP BY website_session_id
),
cart AS (
SELECT
website_session_id,
MIN(created_at) AS cart_time
FROM website_pageviews
WHERE pageview_url = '/cart'
GROUP BY website_session_id
),
shipping AS (
SELECT
website_session_id,MIN(created_at) AS shipping_time
FROM website_pageviews
WHERE pageview_url = '/shipping'
GROUP BY website_session_id
),
billing AS (
SELECT website_session_id,MIN(created_at) AS billing_time
FROM website_pageviews
WHERE pageview_url IN ('/billing', '/billing-2')
GROUP BY website_session_id
),
confirmation AS (
SELECT website_session_id,MIN(created_at) AS confirmation_time
FROM website_pageviews
WHERE pageview_url = '/thank-you-for-your-order'
GROUP BY website_session_id
),
journey AS (
SELECT
p.website_session_id,p.products_time,c.cart_time,
s.shipping_time,b.billing_time,cf.confirmation_time
FROM products p
LEFT JOIN cart c ON p.website_session_id = c.website_session_id
LEFT JOIN shipping s ON p.website_session_id = s.website_session_id
LEFT JOIN billing b ON p.website_session_id = b.website_session_id
LEFT JOIN confirmation cf ON p.website_session_id = cf.website_session_id
),
valid_funnel AS (
SELECT *,
-- Products to Cart
CASE
	WHEN cart_time > products_time THEN 1 ELSE 0
	END AS reached_cart,
-- Cart to Shipping
CASE
	WHEN cart_time > products_time AND shipping_time > cart_time
	THEN 1 ELSE 0
	END AS reached_shipping,
-- Shipping to Billing
CASE
	WHEN cart_time > products_time
	AND shipping_time > cart_time AND billing_time > shipping_time
	THEN 1 ELSE 0
	END AS reached_billing,
-- Billing to Order Confirmation
CASE
	WHEN cart_time > products_time
	AND shipping_time > cart_time
	AND billing_time > shipping_time
	AND confirmation_time > billing_time THEN 1 ELSE 0
	END AS completed_order FROM journey
)
SELECT
COUNT(*) AS products_sessions,
SUM(reached_cart) AS cart_sessions,
SUM(reached_shipping) AS shipping_sessions,
SUM(reached_billing) AS billing_sessions,
SUM(completed_order) AS confirmation_sessions,
-- Stage-wise Conversion Rates
ROUND(SUM(reached_cart) / COUNT(*) * 100,2) AS products_to_cart_cvr,
ROUND(SUM(reached_shipping) / SUM(reached_cart) * 100,2) AS cart_to_shipping_cvr,
ROUND(SUM(reached_billing) / SUM(reached_shipping) * 100,2) AS shipping_to_billing_cvr,
ROUND(SUM(completed_order) / SUM(reached_billing) * 100,2) AS billing_to_order_cvr
FROM valid_funnel;

-- Bounce Rate Analysis
WITH session_pageviews AS (
SELECT website_session_id,
COUNT(*) AS total_pageviews
FROM website_pageviews
GROUP BY website_session_id
)
SELECT
COUNT(*) AS total_sessions,
SUM(CASE WHEN total_pageviews = 1 THEN 1 ELSE 0 END) AS bounced_sessions,
SUM(CASE WHEN total_pageviews > 1 THEN 1 ELSE 0 END) AS non_bounced_sessions,
ROUND(SUM(CASE WHEN total_pageviews = 1 THEN 1 ELSE 0 END) / COUNT(*) * 100,2
) AS bounce_rate
FROM session_pageviews;

-- Business Problem 5 - Monthly Revenue, COGS, Net Revenue & Refund Impact
with monthly_summary as (
select 
date_format(created_at,'%Y-%m') as mn,
sum(price_usd) as gross_revenue,
sum(cogs_usd) as cogs,
sum(price_usd) - sum(cogs_usd) as gross_profit
from orders 
group by date_format(created_at,'%Y-%m')
),
monthly_refunds as (
select
date_format(created_at,'%Y-%m') as mn,
sum(refund_amount_usd) as refunds
from order_item_refunds 
group by date_format(created_at,'%Y-%m')
)
select ms.mn,
coalesce(ms.gross_revenue,0) as gross_revenue,
coalesce(ms.cogs,0) as cogs,
coalesce(ms.gross_profit,0) as gross_profit,
coalesce(mr.refunds,0) as refunds,
coalesce(ms.gross_revenue,0)-coalesce(mr.refunds,0) as net_revenue,
coalesce(ms.gross_revenue,0)-coalesce(ms.cogs,0)-coalesce(mr.refunds,0)
as adjusted_profit_proxy
from monthly_summary ms 
left join monthly_refunds mr on ms.mn = mr.mn
order by mn;





