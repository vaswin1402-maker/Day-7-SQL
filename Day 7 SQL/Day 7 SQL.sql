create database customerDB;

use customerdb;

-- 1)

create table customers (customer_id INT PRIMARY KEY, customer_name VARCHAR(50), city VARCHAR(50));

create table orders ( order_id INT PRIMARY KEY, customer_id INT, product_name VARCHAR(50), amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id));
    
-- 2)

insert into customers ( customer_id, customer_name, city) 
			values (1, 'Ajith Kumar', 'Hydrabad'),
                   (2, 'Vikram', 'Chennai'),
                   (3, 'Dhanush', 'Mumbai'),
                   (4, 'Priya', 'Delhi'),
                   (5, 'Swetha', 'Kerla');
                   
insert into orders ( order_id, customer_id, Product_name, amount) 
			values (101, 1, 'Laptop', 25000.00),
                   (102, 2, 'Mobile', 15000.00),
                   (103, 3, 'Headphones', 2500.00),
                   (104, 4, 'Monitor', 10000.00),
                   (105, 5, 'Keyboard', 8000.00);
                   
-- 3)

select c.customer_name, o.order_id, o.product_name, o.amount from customers c inner join orders o on c.customer_id = o.customer_id;

-- 4)

select c.customer_name, o.order_id, o.product_name from customers c left join orders o on c.customer_id = o.customer_id;
