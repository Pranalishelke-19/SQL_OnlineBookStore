SELECT  * FROM online_bookstore.orders;
SELECT * FROM online_bookstore.books;
SELECT * FROM online_bookstore.customers;

--##1.retrieve all books in the "fiction"genre:
select * from online_bookstore.books
where Genre = "fiction";
 
--##2. find books published after the year 1950:
select * from  online_bookstore.books
where Published_Year > 1950;

--##3.list all customers from the canada:
select * from online_bookstore.customers
where country = "canada";

--##4.show orders placed in November 2023:
select * from online_bookstore.orders
where Order_date between '2023-11-01' and '2023-11-30';

--##5.Retrieve the total stock of books available:
select sum(stock) as total_stock from online_bookstore.books;

--##6.find the details of the most expensive book:
select* from online_bookstore.books
order by Price desc
limit 1;

--##7.show all customers who ordered more than 1 quantity of a book:
SELECT  * FROM online_bookstore.orders
where Quantity > 1;

--##8.retrieve all orders where the total amount exceeds $20: 
SELECT  * FROM online_bookstore.orders
where Total_Amount > 20; 

--##9.list all geners available in the books table:
select distinct Genre from online_bookstore.books;

--##10.find the book with the lowest stock:
SELECT * FROM online_bookstore.books
order by stock 
limit 1;

--##11.calculate the total revenue generated from all orders:
select sum(Total_Amount) as revenue from online_bookstore.orders;

--##ADVANCE QUESTION:

--##1.Retrieve the total no. of books sold for each genre: 
 select b.Genre ,sum(o.Quantity) as Total_books_sold
 from online_bookstore.orders o
 join online_bookstore.books b on o.Book_ID = b.Book_ID
 group by b.Genre;
 
 --##2.find the average price of books in the 'fantasy'genre:
 select avg(Price) as avg_prize
 from online_bookstore.books
 where Genre = "Fantasy";
 
 --##3.list customers who have placed at least 2 orders:
 select o.Customer_ID,c.Name,count(o.Order_ID) as order_count
 from online_bookstore.orders o
 join online_bookstore.customers c on o.Customer_ID = c.Customer_ID
 group by o.Customer_ID ,c.Name
 having count(o.Order_ID) >=2;
 
 --##4.find the most frequently orderd book:
 select Book_ID,count(Order_ID) as order_count
 from online_bookstore.orders
 group by Book_ID
 order by order_count desc
 limit 1;
 select o.Book_ID,b.Title,count(o.Order_ID) as order_count
 from online_bookstore.orders o 
 join online_bookstore.books b on o.Book_ID=b.Book_ID
 group by o.Book_ID,b.Title
 order by order_count desc
 limit 1;
 
 --##5.show the top 3 most expensive books of "fantasy" genre:
select * from online_bookstore.books
where Genre = "Fantasy"
order by Price desc limit 3 ;

--##6.Retrieve the total quantity of books sold by each author:
select b.Author,sum(o.Quantity) as quantity_b_sold
from online_bookstore.orders o
join online_bookstore.books b on o.Book_ID=b.Book_ID
group by b.Author;

--##7.list the cities where customers who spent over $30 are located:
select distinct c.city ,Total_Amount from online_bookstore.customers c 
join online_bookstore.orders o on c.Customer_ID=o.Customer_ID
where Total_Amount > 30;    

--##8.find the customer who spent the most on orders:
select c.Customer_ID, c.Name,sum(o.Total_Amount) as total_spend
from online_bookstore.orders o 
join online_bookstore.customers c on c.Customer_ID = o.Customer_ID
group by c.Customer_ID, c.Name
order by total_spend desc
limit 1;

--##9.calculate the stock remaining after fulfilling all orders:
select b.Book_ID, b.Title, b.Stock , coalesce(sum(o.Quantity),0) as order_quantity,
  b.stock - coalesce(sum(o.Quantity),0) as remaining_quantity
from online_bookstore.books b
left join online_bookstore.orders o on b.Book_ID = o.Book_ID
group by b.Book_ID, b.Title, b.Stock;  

 
SELECT  * FROM online_bookstore.orders;
SELECT * FROM online_bookstore.books;
SELECT * FROM online_bookstore.customers;