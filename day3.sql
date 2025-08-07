use ecommercedb;

 -- 1. Select all customers  
select * from customers;

 -- 2. Select specific columns: customer name and email
 select first_name , last_name, email from customers;
 
 -- 3. Select products with price > 10,000
 select * 
 from products
 where price >10000;
 
 
 -- 4. Select orders with status = 'Completed'
 select *
 from orders
 where status='completed';
 
 -- 5. Get customer details living in 'Bangalore' (with LIKE)
 select *
 from customers
 where city like 'Banglore%';
 
-- 6. Products with price between 5,000 and 80,000
select * 
from products
where price between 5000 and 8000;

-- 7. Customers from either Karnataka OR Telangana
select *
from customers
where state = 'Karnataka' or state ='Telanga';

-- 8. Orders placed by customer with ID = 2 AND status = 'Shipped'
select *
from orders
where customer_id=2 and status ='shipped';

-- 9. List top 2 most expensive products
select *
from products
order by price desc
limit 2;

-- 10. Show customer names in alphabetical order
select first_name , last_name 
from customers
order by first_name asc;

-- 11. List all orders with customer names
select o.order_id, c.customer_id , o.status, o.order_date
from orders o
join customers c on o.customer_id=c.customer_id;

-- 12. List all order items with product names

select oi.order_id, p.name as product_name, oi.quantity, oi.price
from order_items oi
join products p on oi.product_id=p.product_id;

-- 13. Show payments along with customer and order status
select   p.payment_id, c.first_name, c.last_name, o.status, p.amount, p.method
from payments p
join orders o on p.order_id =o.order_id
join customers c on o.customer_id=c.customer_id;