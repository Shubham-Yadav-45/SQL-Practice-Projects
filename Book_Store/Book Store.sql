-- Create Database
CREATE DATABASE Bookstore;



-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;



-- 1) Retrieve all books in the "Fiction" genre:
select * from books
where Genre='Fiction'


-- 2) Find books published after the year 1950:
SELECT 
    *
FROM
    books
WHERE
    Published_Year > 1950


-- 3) List all customers from the Canada:
select Name from customers
where Country='Canada' 


-- 4) Show orders placed in November 2023:
select * from orders 
where Order_Date Between '2023-11-01' AND '2023-11-30';


-- 5) Retrieve the total stock of books available:
select sum(Stock) as Total_Stock from books


-- 6) Find the details of the most expensive book:
select Title, Price from books
order by Price Desc Limit 1


-- 7) Show all customers who ordered more than 1 quantity of a book:
Select * From orders
where Quantity>'1'

-- 8) Retrieve all orders where the total amount exceeds $20:
Select * from orders
where Total_Amount>'20'


-- 9) List all genres available in the Books table:
Select Distinct Genre From books


-- 10) Find the book with the lowest stock:
select Title, stock from books
order by stock Limit 1


-- 11) Calculate the total revenue generated from all orders:
Select SUM(Total_Amount)as Revenue from orders 




-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:
Select b.Genre,SUM(o.Quantity)as Total_Sales
from books b Join orders o ON b.Book_ID = o.Book_ID
group by b.genre



-- 2) Find the average price of books in the "Fantasy" genre:
Select Genre,AVG(Price) From books
where Genre='Fantasy' 


-- 3) List customers who have placed at least 2 orders:
Select Customer_ID, Count(Order_ID) from orders
group by Customer_ID
Having Count(Order_ID)>=2

-- 4) Find the most frequently ordered book:
SELECt Book_ID,Count(Order_ID) from orders
group by Book_ID
order by Count(Order_ID) desc limit 10



-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
SElect Title,Price from books
where Genre='Fantasy'
order By Price Desc Limit 1



-- 6) Retrieve the total quantity of books sold by each author:
Select b.Author,sum(o.Quantity) as Quantity
from books b join orders o on b.Book_ID = o.Book_ID
group by b.Author



-- 7) List the cities where customers who spent over $30 are located:
Select Distinct c.City,o.Total_Amount
from customers c join orders o ON o.Customer_ID = c.Customer_ID
Where o.Total_Amount>30


-- 8) Find the customer who spent the most on orders:
Select c.Customer_ID,c.Name,Sum(o.Total_Amount) as Total_Spent
from customers c join orders o ON c.Customer_ID=o.Customer_ID
Group By  c.Customer_ID,c.Name
order by Total_Spent desc Limit 10


--9) Calculate the stock remaining after fulfilling all orders:
Select b.Book_ID,b.Title,b.Stock,
from books b Left Join orders o ON b.Book_ID = o.Book_ID
Group By b.Book_ID

