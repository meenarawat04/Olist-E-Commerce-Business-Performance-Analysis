--Note Revenue is Sum(price) excluding freight
-- order_item
select * from ol_orders

--Checking for orders with Freight as 0 value
select * from ol_order_items where freight_value = 0

--Checking for Null values in price column
select * from ol_order_items where price is null --no record found

-- Checking for no. of order items in ol_order_items tabl for each order_id column
Select order_id, count(*) as order_item_count
from ol_order_items
group by order_id
having count(*)>1

--Total value(Price) and total Orders which are Unavailable and Cancelled status for 2016,2017,2018
Select sum(price) as Total_Value, count(distinct order_id) as Order_Count from ol_order_items
where order_id in (
Select order_id from ol_orders where order_status in ('unavailable','canceled'))

-- Finding total Revenue value for the business but unavailable and canceled orders are excluded and only for 2017 & 2018
Select sum(oi.price), count(distinct oi.order_id) 
from ol_order_items oi
left join ol_orders o on oi.order_id = o.order_id
where o.order_status not in ('unavailable','canceled') AND
o.order_purchase_timestamp > '20170101' AND o.order_purchase_timestamp < '20190101'

--Revenue for 2016
Select sum(oi.price) from ol_order_items oi
left join ol_orders o on oi.order_id = o.order_id
where o.order_status not in ('unavailable','canceled') AND
year(o.order_purchase_timestamp) = 2016
