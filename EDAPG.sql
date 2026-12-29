select * from sales_data;

-- 1. Data Exploration
select * from information_schema."tables" t 
where table_name='sales_data';

-- 2. Dimension Exploration
-- explore all contires,customers come from.
select distinct customer_country from sales_data
order by customer_country ;
-- explore all product category
select distinct product_category from sales_data;

-- explore all payment method
select distinct payment_method from sales_data;

-- 3. Data Exploration
-- find the data of the first and last order 
-- hoe many years of sales are available

select
min(order_date) as first_order,
max(order_date) as recent_order,
age(max(order_date)::date, min(order_date)::Date) as range_of_order
from sales_data;

-- find the first and last shipping date
select
max(shipping_date) as last_shipping_date,
min(shipping_date) as first_shipping_date
from sales_data;

-- table has empty shipping_date so updating those cell
update sales_data
set shipping_date=current_date
where shipping_date is null;

-- run the above query again 
select
max(shipping_date) as last_shipping_date,
min(shipping_date) as first_shipping_date
from sales_data;

-- 4. Measure Exploration (Big Numbers)
-- find the total sales
select sum(total_amount) as total_sales from sales_data;

-- find how many items are sold
select sum(quantity) as total_item_sold from sales_data;

-- find the average selling price
select avg(unit_price) as avg_price from sales_data;

-- find the total number of orders
select count(distinct order_id) as total_order from sales_data;

--find the total number of products
select count(distinct product_id) as total_product from sales_data;

-- find the total number of customer
select count(customer_id) as total_customer from sales_data;

-- find total number of customers that has placed order
select count(distinct customer_id) as customer_with_order
from sales_data sd;

-- generate a report that shows all key metrics of the business
select 'Total Sales' as Measure_Name,sum(total_amount) as Measure_value from 
sales_data
union all 

select 'Total Quantity', sum(quantity) from sales_data sd 
union all

select 'Average Price', AVG(unit_price) from sales_data sd
union all

select 'Total No. Orders',count(distinct order_id) from sales_data 
union all

select 'Total No. Products',count(product_id) from sales_data
union all

select 'Total No. Customers', count(Customer_id) from sales_data sd 
union all

select 'Customers_who_placed_order', count(distinct customer_id)
from sales_data

-- 5.Magnitude
-- find total customers by the countries
select
customer_country,
count(Customer_id) as total_customers
from sales_data
group by customer_country
order by total_customers desc;


-- find the total customer by state
select customer_state,count(customer_id) as total_customer
from sales_data sd
group by customer_state 
order by total_customer desc;

-- find the total product by category
select product_category,count(product_id) as total_product
from sales_data sd 
group by product_category
order by total_product desc;

-- What is the average costs in each category?
select product_category,avg(total_amount) as average_costs
from sales_data sd 
group by product_category
order by average_costs desc;


-- what is the total revenue generated for each category?
select product_category,sum(total_amount) as total_revenue
from sales_data sd 
group by product_category 
order by total_revenue desc;


-- what is the distribution of sold items across countries
select
customer_country,sum(quantity) as total_items_distribute
from sales_data sd 
group by customer_country 
order by total_items_distribute desc;


-- 6. Ranking
-- which 5 products generate highest revenue
select
product_name,
sum(total_amount) as total_revenue
from sales_data sd 
group by product_name 
order by total_revenue desc 
limit 5;

-- what are the 5 worst - performing products in terms of sales
select
product_name,sum(total_amount) as total_revenue
from sales_data
group by product_name
order by total_revenue 
limit 5;

-- find the top 10 customer who have generate the highest revenue 
select customer_name,sum(total_amount) as total_revenue
from sales_data sd 
group by customer_name
order by total_revenue desc
limit 10;

-- find the 3 customer with fewer order
select customer_name,count(order_id) as number_of_order
from sales_data sd 
group by customer_name 
order by number_of_order
limit 3;











