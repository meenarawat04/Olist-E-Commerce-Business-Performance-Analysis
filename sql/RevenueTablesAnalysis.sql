-- Note : Revenue = Sum(Price) excluding freigh 
-- Finding total Revenue for the business but unavailable and canceled orders are excluded and for 2016, 2017 & 2018
Select round(sum(oi.price),2) as TotalRevenue, count(distinct oi.order_id) As TotalOrders 
from ol_order_items oi
left join ol_orders o on oi.order_id = o.order_id
where o.order_status not in ('unavailable','canceled')

-- Finding Revenue yearwise 
Select round(sum(oi.price),2) as Total_Revenue, year(o.order_purchase_timestamp) as Revenue_Year
from ol_order_items oi
left join ol_orders o on oi.order_id = o.order_id
where o.order_status not in ('unavailable','canceled')
group by year(o.order_purchase_timestamp)
order by Total_Revenue desc

--Total_value(Price) and total Orders which are Unavailable and Cancelled status for 2016,2017,2018
Select sum(price) as Total_Value, count(distinct order_id) as Order_Count from ol_order_items
where order_id in (
Select order_id from ol_orders where order_status in ('unavailable','canceled'))

--Finding total Revenue value for the business but unavailable and canceled orders are excluded and only for 2017 & 2018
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
