select * from sales_data;

-- 1. Concat 
select concat ('Hello','World');
select concat ('Hello ','World');

-- concat on real data 
select concat(replace(customer_name,' ',''),customer_id)as unique_id
from sales_data;

-- CONCAT_WS
-- concat with seperator
-- we can able to provide anything between the column value   
select concat_ws(' ',customer_name,customer_id) as unique_id
from sales_data;

-- SUBSTRING
-- substr()b  
select substr('hello world',1,5);
select substr(customer_name,1,5) as substring_of_name
from sales_data;

-- REPLACE
select  replace(customer_name,'Heather Evans','Yogesh Timsina'),customer_id,customer_email
from sales_data sd ;

-- REVERSE
select reverse('Hello World');

select reverse(customer_name) as reverse_name
from sales_data; 

--LENGTH

select length('Hello World');

select length(Customer_name) as name_lenth
from sales_data;

select customer_name
from sales_data sd 
where length(customer_name)>15;


-- LEFT

select left('Data Engineering',4);

select left(customer_name,5) from  sales_data sd ;


-- RIGHT
select right('Data Engineering',4);

select right(customer_name,5) from  sales_data sd ;

-- TRIM
select trim (' Hello! ');

-- trim only removes whitespace from first and last position not from middle 


select trim(customer_name) as without_space
from sales_data sd ; 

-- position

select position('lo' in 'Hello world');

select position ('a' in customer_name) from sales_data sd ;
















