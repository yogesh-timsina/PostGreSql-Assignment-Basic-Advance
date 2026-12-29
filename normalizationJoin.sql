-- 1. INNER JOIN/ JOIN
-- customers--> orders
select c.customer_name,c.customer_phone,o.order_date
from customers_3nf c
inner join orders_3nf o
on c.customer_id = o.customer_id;

-- employees --> orders
select e.employee_name,o.order_date
from employees e 
inner join orders_3nf o
on e.employee_id=o.employee_id;

-- left join
-- customer--> orders
select c.customer_name,c.customer_phone,o.order_date
from customers_3nf c
left join orders_3nf o
on c.customer_id=o.customer_id;


-- orders_3nf --> order_items
select o.order_date,oi.quantity
from orders_3nf o
left join order_items oi 
on o.order_id=oi.order_id ;

-- RIGHT JOIN
-- employees ---> orders_3nf
select e.employee_name,o.order_date
from employees e
right join orders_3nf o
on e.employee_id=o.employee_id;

-- suppliers --> product
select s.supplier_name,s.supplier_country,p.product_name,p.product_category
from suppliers s 
right join products_3nf p
on s.supplier_id=p.supplier_id;

-- 4.full outer join

-- cutomers_3nf--->orders_3nf
select c.customer_name,c.customer_phone,o.order_date
from customers_3nf c
full outer join orders_3nf o
on c.customer_id=o.customer_id;

-- employees --> orders_3nf
select e.employee_name,o.order_date
from employees e 
full outer join orders_3nf o
on e.employee_id=o.employee_id;

-- 5. cross join 
-- customers_3nf --> orders_3nf
select c.customer_name,c.customer_phone,o.order_date
from customers_3nf c
cross join orders_3nf o;


-- 6. LEFT ANTI JOIN
-- customers_3nf--> orders_3nf
select * from customers_3nf c
left  join orders_3nf o
on c.customer_id =o.customer_id
where o.customer_id is null ;

select * from employees e
left join orders_3nf o 
on e.employee_id=o.employee_id
where o.employee_id is null ;

-- 3. Right Anti Join
-- suppliers --> products_3nf
select * from suppliers as s
right join products_3nf as p
on s.supplier_id=p.supplier_id
where p.supplier_id is null;

-- orders_3nf ---> order_items
select * from orders_3nf as o
right join order_items as oi
on o.order_id =oi.order_id
where oi.order_id is null;


-- Full anti join
-- returns only unmatch rows from both table

select * from orders_3nf as o
full join order_items oi
on o.order_id=oi.order_id
where o.order_id is null or oi.order_id is null;



