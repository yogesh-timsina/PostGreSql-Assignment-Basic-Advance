-- Performing window function on sales_data
-- find the total sales amount across all orders
select sum(total_amount) as total_sales
from sales_data;

-- find the total sales amount for each product
select product_name,product_id,sum(total_amount) as total_sales
from sales_data
group by product_name,product_id;

-- Aggregate Functions
select distinct product_name,product_id,sum(total_amount) over(partition by product_name) as TotalSalesAmount
from sales_data
order by product_id;

select  customer_id,customer_name,
max(total_amount) over (partition by total_amount) as total_amount_of_customer
from sales_data
order by customer_id ;

-- Rank Function
select product_name,product_id,total_amount,
rank() over (order by total_amount desc) as RankofTotalAmount
from sales_data;

-- dense rank 
select product_name,product_id,total_amount,
dense_rank() over (order by total_amount)as RankofTotalAmount
from sales_data;

-- Both assign the exact same rank to identical values, but RANK() 
-- skips subsequent numbers to leave gaps(1 1 vayo vane next 2 navai 3 hunxa)
-- while DENSE_RANK() continues sequentially without gaps.(dense rank ma 1 1 vaye pani tespaxi 2 hunxa)


-- Row Number)()
select customer_name,product_name,quantity,total_amount,
row_number() over(partition by product_name order by total_amount desc) as customer_row_no
from sales_data;

-- percent_rank 

select customer_name, product_name,quantity,total_amount,
round(percent_rank()over(partition by product_name order by total_amount desc)::numeric,2) as customer_pct_rank
from sales_data;


-- lead and lag
select *,
lag(total_amount) over(partition by product_category order by product_id) as product_amount
from sales_data;

-- value of previous record is upload to alias column
-- if lag(total_amount, 2,0)-> 2 value previous then 0 

select *,
lead(total_amount) over(partition by product_category order by product_id ) as product_amount
from sales_data;

-- opposite of lag

-- First value
-- very first record extract from partition
select product_name,product_category,
FIRST_VALUE(product_name) over(partition by product_category order by total_amount) 
as most_sold_product
from sales_data;