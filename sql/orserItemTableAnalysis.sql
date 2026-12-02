-- order_item
select * from ol_orders
select * from ol_order_items where freight_value = 0
select sum(payment_value) from ol_order_payments where order_id = 'fa65dad1b0e818e3ccc5cb0e39231352'
select price+freight_value from ol_order_items where order_id = 'fa65dad1b0e818e3ccc5cb0e39231352'
select * from ol_order_items where order_id = 'fa65dad1b0e818e3ccc5cb0e39231352'
select * from ol_orders where order_id = 'fa65dad1b0e818e3ccc5cb0e39231352'

--Checking for the orders which have pament_value as 0
-- 3 orders are found with total payment_value as 0
-- (00b1cb0320190ca0daa2c88b35206009, '4637ca194b6387e2d538dc89b124b0ee', 'c8c528189310eaa44a745b8d9d26908b')
-- these are Cancelled orders
select order_id,sum(payment_value) as total_payment from ol_order_payments where order_id in 
(select order_id from ol_order_payments where payment_value = 0)
group by order_id 

-- Use of CTE for finding out the orders information which have total payment_value as 0
With ZeroPaymentValueOrder As ( 
Select order_id,sum(payment_value) as total_payment from ol_order_payments 
group by order_id
having sum(payment_value) = 0 
)
Select * from ol_orders where order_id In (Select order_id from ZeroPaymentValueOrder)


--
select order_id,price+freight_value from ol_order_items where order_id in
(select order_id from ol_order_payments where payment_value = 0)
order by order_id

-- Checking for orders with payment_value as 0
select order_id, payment_sequential from ol_order_payments where payment_value = 0 -- 9 orders have 0 value as payment_value

--Checking for same orders, which have payment value as 0, in order_items table
Select * from ol_order_items where order_id In
(select order_id from ol_order_payments where payment_value = 0) --only 5 orders record are found

select op.order_id from ol_order_payments op 
left join ol_order_items oi on op.order_id = oi.order_id 
where op.payment_value = 0 

--checking for Null values in price column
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

-- finding total GMV value for the business but unavailable and canceled orders are excluded and only for 2017 & 2018
Select sum(oi.price), count(distinct oi.order_id) 
from ol_order_items oi
left join ol_orders o on oi.order_id = o.order_id
where o.order_status not in ('unavailable','canceled') AND
o.order_purchase_timestamp > '20170101' AND o.order_purchase_timestamp < '20190101'

--GMV for 2016
Select sum(oi.price) from ol_order_items oi
left join ol_orders o on oi.order_id = o.order_id
where o.order_status not in ('unavailable','canceled') AND
year(o.order_purchase_timestamp) = 2016
