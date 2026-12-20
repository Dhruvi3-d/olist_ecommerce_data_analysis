CREATE DATABASE olist_analysis;

USE olist_analysis;
SHOW TABLES;
SELECT * FROM olist_orders_dataset;
select * from olist_order_payments_dataset;
SELECT * FROM olist_order_items_dataset;
SELECT * FROM olist_customers_dataset;

select order_status ,count(*) as total from olist_orders_dataset 
group by order_status
order by total desc;
select sum(price) as revenue from olist_order_items_dataset;
select avg(price) as average from olist_order_items_dataset;
select sum(freight_value) as total_ship from olist_order_items_dataset;

select payment_type,count(*) as total from olist_order_payments_dataset
group by payment_type
order by total desc;

SELECT product_id ,count(*) , sum(price) as rev FROM  olist_order_items_dataset
group by product_id
order by rev desc;

select customer_state ,count(*) from olist_customers_dataset
group by customer_state
order by count(*) desc;

select olist_customers_dataset.customer_state ,olist_orders_dataset.order_id, olist_customers_dataset.customer_id from olist_customers_dataset
join olist_orders_dataset
on olist_customers_dataset.customer_id = olist_orders_dataset.customer_id

select olist_order_items_dataset.product_id,olist_customers_dataset.customer_state ,olist_orders_dataset.order_id, olist_customers_dataset.customer_id from olist_customers_dataset
join olist_orders_dataset
on olist_customers_dataset.customer_id = olist_orders_dataset.customer_id
join olist_order_items_dataset
on olist_orders_dataset.order_id = olist_order_items_dataset.order_id

select  olist_customers_dataset.customer_state , count(*)  from olist_customers_dataset
join olist_orders_dataset
on olist_customers_dataset.customer_id = olist_orders_dataset.customer_id
join olist_order_items_dataset
on olist_orders_dataset.order_id = olist_order_items_dataset.order_id
group by customer_state
order by count(*) desc limit 10

select olist_customers_dataset.customer_unique_id , count(*) from olist_customers_dataset
join olist_orders_dataset
on  olist_customers_dataset.customer_id = olist_orders_dataset.customer_id
group by customer_unique_id
order by count(*) desc limit 10

select payment_type , sum(payment_value) as total from olist_order_payments_dataset
group by payment_type
order by total desc

select DATE_FORMAT(order_purchase_timestamp, '%Y-%m') as period   ,sum(price) from 
olist_orders_dataset  join olist_order_items_dataset
on olist_order_items_dataset.order_id = olist_orders_dataset.order_id
group by period
order by sum(price) desc

select sum(price)/count(distinct order_id) as Aov from olist_order_items_dataset;

select avg (datediff(order_delivered_customer_date , order_purchase_timestamp )) as avgtime from olist_orders_dataset;