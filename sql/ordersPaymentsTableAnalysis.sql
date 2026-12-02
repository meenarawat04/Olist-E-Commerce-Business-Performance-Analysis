--order_payments

Select * from ol_order_payments

-- Checking for orders with payment_value as 0
select order_id, payment_sequential from ol_order_payments where payment_value = 0 -- 9 orders have 0 value as payment_value

--Checking for same orders, which have payment value as 0, in order_items table
Select * from ol_order_items where order_id In
(select order_id from ol_order_payments where payment_value = 0) --only 5 orders record are found

-- Finding out orders and their total value(price_freight), which have payment_value as 0
-- out of 9(unique are only 8) orders only 5 are there in order_item table, 3 are not, those are in order table
select order_id,price+freight_value as OrderValueTotal from ol_order_items where order_id in
(select order_id from ol_order_payments where payment_value = 0)
order by order_id

--Checking for the orders which have pament_value as 0 in payments table 
--(One order value can be paid in multiple payment installments, and out of which some payment_values are 0
--for this 1. the total payment_value of all installments are equal to the amount of order
--but 2. some payment_value has total as 0 and those are Cancelled orders.)
-- 3 orders are found with total payment_value as 0
-- (00b1cb0320190ca0daa2c88b35206009, '4637ca194b6387e2d538dc89b124b0ee', 'c8c528189310eaa44a745b8d9d26908b')
select order_id,sum(payment_value) as total_payment from ol_order_payments where order_id in 
(select order_id from ol_order_payments where payment_value = 0)
group by order_id 

select sum(payment_value) from ol_order_payments where order_id = 'fa65dad1b0e818e3ccc5cb0e39231352'
select price+freight_value from ol_order_items where order_id = 'fa65dad1b0e818e3ccc5cb0e39231352'
select * from ol_order_items where order_id = 'fa65dad1b0e818e3ccc5cb0e39231352'
select * from ol_orders where order_id = 'fa65dad1b0e818e3ccc5cb0e39231352'


-- Use of CTE for finding out the orders information which have total payment_value as 0
With ZeroPaymentValueOrder As ( 
Select order_id,sum(payment_value) as total_payment from ol_order_payments 
group by order_id
having sum(payment_value) = 0 
)
Select * from ol_orders where order_id In (Select order_id from ZeroPaymentValueOrder)


