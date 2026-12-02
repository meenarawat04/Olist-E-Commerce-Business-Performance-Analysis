
-- ol_orders table
Select * from ol_orders

-- Checking for duplicate in ol_orders table for order_id column -- No duplicate
Select order_id, count(*) as order_count
from ol_orders
Group By order_id
Having count(*)>1

--Checking for Null values in order_id column 
Select * from ol_orders where order_id is null -- no null values

-- Unique order status values (approved,delivered,created,invoiced,processing,unavailable,canceled,shipped)
Select distinct order_status from ol_orders

--Checking for Null values in order_purchase_timestamp column 
Select * from ol_orders where order_purchase_timestamp is null -- no nul values

--Checking for which months and years data is available based on order_purchase_timestamp column
select order_purchase_timestamp, year(order_purchase_timestamp) as Order_year,
		month(order_purchase_timestamp) as order_month,day(order_purchase_timestamp) as order_date 
from ol_orders 
order by order_purchase_timestamp

--Checking for 2016 which months' data is available : 9th,10th and 12th month data only : 329 records
Select month(order_purchase_timestamp) from ol_orders 
where year(order_purchase_timestamp) = 2016
order by month(order_purchase_timestamp)

-- Out of 329 orders how many has canceled or unavailable status : 33 records 
Select count(order_status) from ol_orders
where year(order_purchase_timestamp) = 2016 and 
order_status in ('canceled','unavailable')

--Checking for 2017 which months' data is available : 12 month data is available : 45101 records
Select distinct month(order_purchase_timestamp) from ol_orders 
where year(order_purchase_timestamp) = 2017
order by month(order_purchase_timestamp)

--Checking for 2018 which months' data is available : 1st-10th month data is available : 54011 records
Select distinct month(order_purchase_timestamp) from ol_orders 
where year(order_purchase_timestamp) = 2018
order by month(order_purchase_timestamp)

-- Order_approved_at has Null values and order_status canceled - 141 rows
Select * from ol_orders where order_approved_at is null and order_status = 'canceled'
--19 rows
Select * from ol_orders where order_approved_at is null and order_status != 'canceled'

-- Checking for null values  in order_delivered_carrier_date - 1783 rows
Select count(*) from ol_orders 
where order_delivered_carrier_date is null 

--Checking for null values  in order_delivered_customer_date : 2965 records
Select count(*) from ol_orders 
where order_delivered_customer_date is null 
