-- Display each customer's name along with their order ID.
describe customers;
select* from customers;
use join_practice;
show tables;
DESCRIBE customers;
DESCRIBE orders;
DESCRIBE products;
DESCRIBE order_items;

select * from customers ;
select *from orders;
select * from products;
select *from order_items;

select count(*) from customers;
select count(*)from orders;
select count(*) from products;
select count(*)from order_items;
select city
from customers;
select distinct city
from customers;
