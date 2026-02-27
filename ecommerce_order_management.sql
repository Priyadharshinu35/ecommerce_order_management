create database EcommerceOrder
use EcommerceOrder
select * from users
select * from roles
select * from categories 
select * from products
select * from product_images
select * from inventory
select * from carts
select * from cart_items
select * from orders
select * from order_items
select * from shipping
select * from payments
select * from order_status_history
select * from reviews
update reviews set comment ="very good" where review_id in (5,1,9,6,8)
Delete from payments where payment_id between 20 and 40
drop table user_roles


-- 30 queries
-- basic select queries
-- List all the products whose price is greater than 500 rupees
select product_name,price from products where price >500

-- Display all users whose email contains the word “priya”.
select name , email from users where email  like "%priya%"

-- show all reviews where the rating is exactly 5.
select * from reviews where rating = 5;

-- logical operators
-- List all products that are priced above 500 and belong to a specific category.
select * from products where price > 500 and category_id = 1;

-- retrieve products that are not priced above 1000.
select * from products where not price > 1000;

-- between/in 
-- List all products whose price is between 200 and 1000 rupees
select * from products where price between 200 and 1000;

-- Retrieve reviews whose rating is between 3 and 5.
select * from reviews where rating between 3 and 5;

-- order by/limit
-- Display the top 5 most expensive products ordered by price in descending order.
select * from products order by price desc limit 5;

-- List the cheapest 3 products ordered by price in ascending order.
select * from products order by price asc limit 3;

-- aggregate functions
-- Find the total number of products available in the system
select count(*) from products;

-- Calculate the average price of all products.
select avg(price) from products;

-- find the maximum and minimum product price.
select max(price), min(price) from products;

-- Calculate the total quantity of products added to carts
select sum(quantity) from cart_items;

-- group by 
-- Display the total number of products in each category
select category_id, count(*) as nos from products group by category_id;

-- Calculate the average product price for each category.
select category_id, avg(price) as average from products group by category_id;

-- having
-- List categories that have more than 3 products
select category_id, count(*) from products group by category_id having count(*) > 3;

-- joins
-- Display product names along with their category names.
select p.product_name, c.category_name from products p
join categories c on p.category_id = c.category_id;

-- List all users along with their reviews (include users who have not given reviews).
select u.name, r.rating from users u
left join reviews r on u.user_id = r.user_id;

-- display all reviews along with user names, including reviews where user details are missing.
select u.name, r.rating, r.comment from users u
right join reviews r on u.user_id = r.user_id;

-- display all users and all reviews, even if there is no matching data on either side
select u.name, r.rating from users u
left join reviews r on u.user_id = r.user_id
union
select u.name, r.rating from users u
right join reviews r on u.user_id = r.user_id;

-- subqueries
-- List products whose price is higher than the average product price.
select * from products
where price > (select avg(price) from products);

-- show products that have never received any review
select * from products where product_id not in (select product_id from reviews);

-- list products whose price is greater than any product price in the same table
select * from products where price > any (select price from products);

-- string functions

-- Display all product names in uppercase letters
select upper(product_name) from products;

-- Show product names along with the length of each product name.
select product_name, length(product_name) from products;

-- Concatenate product name and category name into a single column
select concat(p.product_name, ' - ', c.category_name) from products p
join categories c on p.category_id = c.category_id;

-- Extract the first 5 characters from each product name.
select substring(product_name, 1, 5) from products;

-- mathematical function
-- Round the product prices to the nearest integer.
select round(price) from products;

-- Display absolute values of price differences.
select abs(price - 1000) from products;

-- Generate a random number for each product as a discount value.
select rand() from products;

-- date & time
-- Display order status history sorted by latest status date.
select * from order_status_history order by status desc;

-- control flow
-- display products and mark them as cheap if price is below 300, otherwise expensive
select product_name,
if(price < 300, 'cheap', 'expensive') as price_type
from products;

-- Categorize products as Cheap, Moderate, or Expensive based on price.
select product_name,
case
  when price < 300 then 'cheap'
  when price between 300 and 700 then 'moderate'
  else 'expensive'
end as price_level
from products;

-- view
-- create a view to store product name, category name, and price for easy reuse
create view product_category_view as
select p.product_name, c.category_name, p.price
from products p
join categories c
on p.category_id = c.category_id;

-- retrieve all data from the created view.
select * from product_category_view;

-- create a view that shows only expensive products (price > 500)
create view expensive_products as
select product_name, price
from products
where price > 500;
