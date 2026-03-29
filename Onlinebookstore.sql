-- create database
create database onlinebookstore;

-- switch to the database
-- \c onlinebookstore;

-- create tables
drop table if exists books;
create table books(
book_id serial primary key,
title varchar(100),
author varchar(100),
ganre varchar(50),
published_year int,
price numeric(10,2),
stock int
);

drop table if exists customers;
create table customers(
customer_id serial primary key,
Name varchar(100),
Email varchar(100),
phone varchar(15),
city varchar(50),
country varchar(150)
);


drop table if exists orders;
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    book_id INT REFERENCES books(book_id),
    order_date DATE,
    quantity INT,
    total_amount NUMERIC(10,2)
);

select * from books;
select * from customers;
select * from orders;

-- Insert data into books Table
INSERT INTO books (book_id, title, author, ganre, published_year, price, stock)
VALUES
(1, 'Harper', 'Ruskin Bond', 'Fiction', 1950, 99.40, 199),
(2, 'The Guide', 'George Orwell', 'Fantasy', 1960, 77.40, 299),
(3, 'Jane Austen', 'Vikram Seth', 'Mystery', 1970, 66.60, 399),
(4, 'Harry Potter', 'Aravind Adiga', 'Memoir', 1980, 88.20, 499),
(5, 'Animal Farm', 'J.K. Rowling', 'Synth_pop', 1990, 87.90, 599);

-- Insert data into customers Table
INSERT INTO customers (customer_id, name, email, phone, city, country)
VALUES
(1, 'Liam', 'liamhenre01@gmail.com', 9907879445, 'Nagpur', 'India'),
(2, 'Noah', 'Noahgenre01@gmail.com', 9848473694, 'Nagar', 'India'),
(3, 'Oliver', 'Oliverjenre01@gmail.com', 9033742844, 'Ramnagar', 'India'),
(4, 'Aarav', 'Aaravsharma01@gmail.com', 9223984993, 'Udaypur', 'India'),
(5, 'Vihaan', 'Vihaandesana01@gmail.com', 9773549381, 'Raipur', 'India');

-- Insert data into orders Table
INSERT INTO orders (order_id, customer_id, book_id, order_date, quantity, Total_amount)
VALUES
(1, 1, 1, '2020-12-02', 22, 778),
(2, 2, 2, '2021-12-03', 23, 889),
(3, 3, 3, '2022-12-04', 76, 667),
(4, 4, 4, '2023-12-05', 45, 554),
(5, 5, 5, '2024-12-06', 55, 455);

select * from books
where ganre='fiction';

select * from books
where published_year= 1950;

select * from customers
where country='canada';

select * from orders
where order_date between '2023-11-01' and '2023-11-30';

select sum(stock) As Total_stock
from books;

select * from books order by price Desc limit 1;

select * from orders
where quantity>1;

select * from orders
where total_amount >20;

select distinct ganre from books;

select * from books order by stock limit 1;

select sum(total_amount) As revenue from orders;

select * from orders;
select b.ganre, o.quantity from orders o
join books b ON o.book_id =b.book_id
group by b.ganre;

select avg(price) As average_price from books
where ganre= 'fantasy';

SELECT o.customer_id, c.name, COUNT(o.order_id) AS order_count
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(o.order_id) >= 2;

SELECT o.book_id, b.title, COUNT(o.order_id) AS order_count
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY o.book_id, b.title
ORDER BY order_count DESC
LIMIT 1;

select * from books
where ganre ='fanstasy'
order by price Desc limit 3;

select b.author, sum(o.quantity) As Total_books_sold from orders o
Join books b on o.book_id = b.book_id
group by b.author;

SELECT DISTINCT c.city, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.total_amount > 30
LIMIT 0, 1000;

SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spent DESC
LIMIT 1;

SELECT 
    b.book_id,
    b.title,
    b.stock,
    COALESCE(SUM(o.quantity), 0) AS order_quantity,
    b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.stock
ORDER BY b.book_id;

