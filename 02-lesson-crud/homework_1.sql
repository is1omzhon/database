-- TASK 1
select * from products;

-- TASK 2
select distinct country
from customers;

-- TASK 3
select 
	product_name as "ProductName",
	unit_price as "Price"
from products
order by unit_price;

-- TASK 4
select 
	product_name as "ProductName",
	unit_price as "Price"
from products
where unit_price > 20;

-- TASK 5 
select product_name, unit_price, units_in_stock from products
where units_in_stock <= 10;

-- TASK 6 
select product_name, unit_price 
from products
where unit_price Is null;

-- TASK 7 
select product_name from products
order by product_name;

-- TASK 8
select product_name, unit_price 
from products
order by unit_price desc, product_name asc;

-- TASK 9
select company_name, country from customers
where country = 'Germany';

-- TASK 10
select product_name, unit_price from products
order by unit_price asc
limit 5;

-- TASK 11
select product_name, unit_price, units_in_stock
from products
where unit_price > 20 and units_in_stock > 10;

-- Task 12
select company_name, country
from customers
where country = 'Germany' or country = 'France';

-- Task 13
select company_name, country
from customers
where not (country = 'Germany');

-- Task 14
select product_name, unit_price 
from products
where unit_price > 10 and unit_price < 50;

-- Task 15
select product_name, unit_price, units_in_stock
from products 
where unit_price > 25 and units_in_stock > 0
order by unit_price desc
limit 8;