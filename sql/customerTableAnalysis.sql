--ol_customers table
Select * from ol_customers

-- Checking for duplicate in ol_customers table, customer_id column
Select customer_id, count(*) as cust_count
from dbo.ol_customers
group by customer_id
having count(*) > 1
