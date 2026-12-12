create database eccomerce;
use eccomerce;
-- total order
select * from eccomerce.olist_python limit 100000;
select count(order_id)as total_order
from olist_python;
-- delivered order
SELECT count(order_id)as delivered_order
from olist_python
where order_status = 'delivered';
-- cancel order
select count(order_id)as cancel_order
from olist_python
where order_status='canceled';
-- order by year
select year(order_purchase_timestamp)as order_year,
count(order_id)as total_order
from olist_python
group by(order_purchase_timestamp)
order by order_year;
-- Monthly oredr
select month(order_purchase_timestamp)as order_month,
count(order_id)as total_order
from olist_python
group by(order_purchase_timestamp)
order by order_month;
-- late delivery
SELECT COUNT(order_id) AS late_deliveries
FROM olist_python
WHERE order_delivered_customer_date > order_estimated_delivery_date;
-- customer wisse oreder
SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM olist_python
GROUP BY customer_id
ORDER BY total_orders DESC;
