create database coban4;
use coban4;
create table Products(
product_id INT primary key,
product_name VARCHAR(50),
category VARCHAR(50) check (category in('Electronics', 'Books', 'Clothing')),
price DECIMAL
);
create table Orders(
order_id int primary key,
customer_id int,
order_date date,
total_amount decimal
);
-- 1. Sử dụng GROUP BY
select category,
	count(*) as number_of_products
from Products
group by category;
-- 2. Sử dụng GROUP BY với SUM
select customer_id,sum(total_amount) as total_spent
from Orders
group by customer_id;
-- 3. Kết hợp nhiều hàm tổng hợp với GROUP BY
select category,
	count(*) as product_count,
    avg(price) as avg_price,
    max(price) as max_price,
    min(price) as min_price
from Products 
group by category;
-- 4. Sử dụng HAVING để lọc nhóm
select customer_id, 
	sum(total_amount) as total_spent
from Orders
group by customer_id
having sum(total_amount) > 1000;
-- 5. Sử dụng HAVING với COUNT
select category,
	count(*) as product_count
from Products
group by category
having count(*) > 5;
-- 6. Kết hợp GROUP BY, ORDER BY và LIMIT
select customer_id,
	sum(total_amount) as total_spent
from Orders
group by customer_id
order by sum(total_amount) desc
limit 3;use btvnss08;
create table Products(
product_id INT primary key,
product_name VARCHAR(50),
category VARCHAR(50) check (category in('Electronics', 'Books', 'Clothing')),
price DECIMAL
);
create table Orders(
order_id int primary key,
customer_id int,
order_date date,
total_amount decimal
);
-- 1. Sử dụng GROUP BY
select category,
	count(*) as number_of_products
from Products
group by category;
-- 2. Sử dụng GROUP BY với SUM
select customer_id,sum(total_amount) as total_spent
from Orders
group by customer_id;
-- 3. Kết hợp nhiều hàm tổng hợp với GROUP BY
select category,
	count(*) as product_count,
    avg(price) as avg_price,
    max(price) as max_price,
    min(price) as min_price
from Products 
group by category;
-- 4. Sử dụng HAVING để lọc nhóm
select customer_id, 
	sum(total_amount) as total_spent
from Orders
group by customer_id
having sum(total_amount) > 1000;
-- 5. Sử dụng HAVING với COUNT
select category,
	count(*) as product_count
from Products
group by category
having count(*) > 5;
-- 6. Kết hợp GROUP BY, ORDER BY và LIMIT
select customer_id,
	sum(total_amount) as total_spent
from Orders
group by customer_id
order by sum(total_amount) desc
limit 3;