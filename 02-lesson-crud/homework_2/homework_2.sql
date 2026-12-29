
-- Task 1
select product_name
from products
where product_name like 'Ch%';

--Task 2
select product_name
from products
where product_name like '%s';

-- Task 3
select product_name
from products
where product_name like '%on%';

-- Task 4
select product_name
from products
where product_name like 'Ch___';

-- Task 5
select company_name, country
from customers
where country in ('Germany', 'France', 'Brazil');

-- Task 6
select product_name, unit_price
from products
where unit_price between 10 and 30;

-- Task 7
select sum(units_in_stock) as total_units_in_stock
from products;

-- Task 8
select avg(unit_price) as average_price
from products;

-- Task 9
select count(*) as total_products
from products;

-- Task 10
select 
	min(unit_price) as min_price,
	max(unit_price) as max_price
from products;

-- Task 11
select company_name, country
from customers
where country not in ('Germany', 'France');

-- Task 12
select product_name, unit_price
from products
where unit_price not between 10 and 30;

-- Task 13
select product_name
from products
where product_name not like 'Ch%';

-- Task 14
select product_name
from products
where product_name ilike '%chai%';

-- Task 15
select order_id, customer_id, order_date
from orders
where order_date >= '1997-01-01'
  and order_date < '1998-01-01';

-- Task 16
select product_name, unit_price
from products
where unit_price > any 
(select unit_price
from products
where category_id = 1 and unit_price is not null) 
and unit_price is not null;

-- Task 17
select product_name, unit_price
from products
where unit_price > all (
    select unit_price
    from products
    where category_id = 1 and unit_price is not null
)
and unit_price is not null;

-- Task 18
select c.customer_id, c.company_name
from customers c
where exists (
    select 1
    from orders o
    where o.customer_id = c.customer_id
);

-- Task 19
select c.customer_id, c.company_name
from customers c
where not exists (
    select 1
    from orders o
    where o.customer_id = c.customer_id
);

-- Task 20
select product_name, unit_price, product_id
from products
where unit_price is not null
order by unit_price, product_id
limit 10 offset 5;
