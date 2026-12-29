select column_name,data_type, is_nullable
from information_schema."columns" c 
where table_name='sales_data';

-- Normalization of sales_data
-- sales_data is already in 1nf so just creating table and insert value
-- 1nf table -> sales_data_1nf
-- 1nf  table 
create table sales_data_1nf (
row_id int primary key,
order_id int,
order_date varchar(300),
customer_id int,
customer_name varchar(100),
customer_email varchar(100),
customer_phone varchar(20),
customer_city varchar(50),
customer_state varchar(50),
customer_country varchar(100),   
product_id int,
product_name varchar(100),
product_category varchar(50),
unit_price decimal(10,2),
supplier_id int,
supplier_name varchar(100),
supplier_country varchar(50),
employee_id int,
employee_name varchar(100),
employee_dept varchar(50),
quantity int,
discount_pct decimal(5,2),
total_amount decimal(10,2),
payment_method varchar(30),
order_status varchar(20),
shipping_date varchar(300) null
);


-- inserting value into 1nf table

insert into sales_data_1nf
select * from sales_data;

select * from sales_data_1nf sdn;


-- Normalized sales_data_1nf table into 2nf table which include orders_2nf,products_2nf,order_items_2nf
-- orders_2nf table 
create table orders_2nf (
order_id int primary key,
order_date varchar(300),
customer_id int,
customer_name varchar(100),
customer_email varchar(100),
customer_phone varchar(50),
customer_city varchar(50),
customer_state varchar(50),
customer_country varchar(100),
employee_id int,
employee_name varchar(100),
employee_dept varchar(50),
payment_method varchar(30),
order_status varchar(20)
);

insert into orders_2nf
select distinct order_id,order_date,customer_id,customer_name,customer_email,customer_phone,customer_city,customer_state,customer_country,
employee_id,employee_name,employee_dept,payment_method,order_status
from sales_data;

-- products_2nf
create table products_2nf(
product_id int primary key,
product_name varchar(100),
product_category varchar(50),
unit_price decimal(10,2),
supplier_id int,
supplier_name varchar(100),
supplier_country varchar(50)
);

insert into products_2nf
select  distinct product_id,product_name,product_category,
unit_price,supplier_id,supplier_name,supplier_country from sales_data;

select * from products_2nf;

-- order_itmes_2nf
create table order_items_2nf(
row_id int primary key,
order_id int,
product_id int,
quantity int,
discount_pct decimal(5,2),
total_amount decimal(10,2),
shipping_date varchar(300),
foreign key (order_id) references orders_2nf(order_id),
foreign key (product_id) references products_2nf (product_id)
);


-- value insert in order_items_2nf
insert into order_items_2nf
select row_id,order_id,product_id,quantity,discount_pct,total_amount,
shipping_date from sales_data;

select * from order_items_2nf;


-- Normalized 2nf tables  orders_2nf, products_2nf,order_items_2nf into 3nf 
-- -> customers_3nf, employees,suppliers,products_3nf,orders_3nf,order_items

--  3nf

-- 

-- customers table
create table Customers_3nf (
customer_id int primary key,
customer_name varchar(100),
customer_email varchar(100),
customer_phone varchar(50),
customer_city varchar(50),
customer_state varchar(50),
customer_country varchar(100)
);

-- employees table
create table employees (
employee_id int primary key,
employee_name varchar(100),
employee_dept varchar(50)
);

-- suppliers table
create table suppliers (
supplier_id int primary key,
supplier_name varchar(100),
supplier_country varchar(100)
);

-- product table
create table products_3nf (
product_id int primary key,
product_name varchar(100),
product_category varchar(50),
unit_price decimal(10,2),
supplier_id int,
foreign key (supplier_id) references suppliers(supplier_id)
);

-- orders 
create table orders_3nf(
order_id int primary key,
order_date varchar(300),
customer_id int,
employee_id int,
payment_method varchar(30),
order_status varchar(20),
foreign key (customer_id) references customers_3nf(customer_id),
foreign key (employee_id) references employees(employee_id)
);

-- order_items
create table order_items (
row_id int primary key,
order_id int,
product_id int,
quantity int,
discount_pct decimal(5,2),
total_amount decimal(10,2),
shipping_date varchar(300) null,
foreign key (order_id) references orders_3nf(order_id),
foreign key (product_id) references products_3nf(product_id)
);

-- insert data

-- suppliers  data
insert into suppliers
select distinct supplier_id, supplier_name, supplier_country
from sales_data;

-- employees data
insert into employees
select distinct employee_id, employee_name, employee_dept
from sales_data;

-- customers  data
insert into customers_3nf
select distinct customer_id, customer_name, customer_email, customer_phone,
       customer_city, customer_state, customer_country
from sales_data;

-- products  data
insert into products_3nf
select distinct product_id, product_name, product_category, unit_price, supplier_id
from sales_data;

-- orders data
insert into orders_3nf(order_id, order_date, customer_id, employee_id, payment_method, order_status)
select distinct order_id, order_date, customer_id, employee_id, payment_method, order_status
from sales_data;

-- order_items  data
insert into order_items (row_id, order_id, product_id, quantity, discount_pct, total_amount, shipping_date)
select row_id, order_id, product_id, quantity, discount_pct, total_amount, shipping_date
from sales_data;

-- data  check 
select * from products_3nf;
select * from order_items;
select * from orders_3nf;
select * from customers_3nf;
select * from employees;
select * from suppliers;


--  Relationship between the tables
/*
1.One customer Can place many orders,and each order belongs to one customer.
2.one employee can handle many orders, and each order is handled by one employee.
3.one order cantains many line item refers to one product.
4.one supplier can supply many products, and each product has one supplier.
*/












































