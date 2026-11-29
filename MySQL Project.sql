create database Project;
use Project;

-- Create Tables
create TABLE Books (
Book_ID SERIAL PRIMARY KEY,
Title VARCHAR(100),
Author varchar(100),
Genre VARCHAR(50),
Published_Year INT,
Price NUMERIC(10,2),
Stock INT 
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
Customers_ID SERIAL PRIMARY KEY,
Name varchar(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(50),
Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders(
Order_ID SERIAL PRIMARY KEY,
Customer_ID INT REFERENCES Customers(Customer_ID),
Book_ID INT REFERENCES Books(Book_ID),
Order_date DATE,
Quantity INT,
Total_Amount numeric(10, 2)
);

SHOW GLOBAL VARIABLES LIKE 'local_infile';

LOAD DATA LOCAL INFILE
'C:/Users/kp474/OneDrive/Desktop/Books.csv'
INTO TABLE Books
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
IGNORE 1 LINES
(Book_ID, Title, Author, Genre, Published_Year, Price, Stock);


use project;
LOAD DATA LOCAL INFILE
'C:/Users/kp474/OneDrive/Desktop/Books.csv'
INTO TABLE Books
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
IGNORE 1 LINES
(Book_ID, Title, Author, Genre, Published_Year, Price, Stock);


USE PROJECT;
 show global VARIABLES LIKE 'LOCAL_INFILE';
 USE PROJECT;
 LOAD DATA LOCAL INFILE
'C:/Users/kp474/OneDrive/Desktop/Books.csv'
INTO TABLE Books
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
IGNORE 1 LINES
(Book_ID, Title, Author, Genre, Published_Year, Price, Stock);


USE PROJECT;
select * FROM BOOKS;
SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS


 -- 1) Retrieve all books in the " fiction" genre

SELECT * from 'books'
where 'genre' = 'fiction';


-- 1) Retrieve all books in the "fiction" genre:
select * from books where genre='fiction';
 
 
-- 2) find books published after the year 1950:
SELECT * FROM BOOKS WHERE published_year > 1950;

-- 3) list all customer from the canada:
SELECT * FROM CUSTOMERS WHERE COUNTRY = 'CANADA';

-- 4) show order placed in november 2023:
SELECT * FROM ORDERS WHERE ORDER_DATE BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrieve the total stock of books available:
SELECT SUM(STOCK) AS TOTAL_STOCK FROM BOOKS;

-- 6) find the most expensive book:
SELECT * FROM BOOKS ORDER BY PRICE DESC limit 1;

-- 7) show all customer who order more than 1 quanatity of a book:
SELECT * FROM ORDERS WHERE QUANTITY>1;

-- 8) Retrieve all order where the total ammount exceeds $20:
SELECT * FROM ORDERS WHERE TOTAL_AMOUNT > 20;

-- 9) List all the genre available in the books table:
SELECT DISTINCT GENRE FROM BOOKS;

-- 10) Find the book with the loswest stock:
SELECT * FROM BOOKS ORDER BY STOCK ASC LIMIT 1;

-- 11) Calculate the total revenue generated from all ordes:
SELECT SUM(TOTAL_AMOUNT) AS REVENUE FROM ORDERS;

-- ADVANCE QUESTIONS :

-- 1) Retrieve the total number of books sold for each genre:
SELECT B.GENRE, SUM(O.QUANTITY) AS TOTAL_BOOKS_SOLD
FROM ORDERS O 
JOIN BOOKS B ON O.BOOK_ID = B.BOOK_ID
GROUP BY B.GENRE;

-- 2) Find the average price of books in the "fantasy" genre:
SELECT AVG(PRICE) AS AVERAGE_PRICE 
FROM BOOKS
WHERE GENRE = 'FANTASY';


-- 3) List customer who have placed at least 2 orders:
SELECT 
    O.CUSTOMER_ID, 
    C.Name, 
    COUNT(O.ORDER_ID) AS ORDER_COUNT
FROM ORDERS O
JOIN CUSTOMERS C 
    ON O.CUSTOMER_ID = C.Customers_ID
GROUP BY 
    O.CUSTOMER_ID, 
    C.Name
HAVING COUNT(O.ORDER_ID) >= 2; 


-- 4) Find the most frequently ordered book:
SELECT BOOK_ID, COUNT(ORDER_ID) AS ORDER_COUNT
FROM ORDERS
GROUP BY BOOK_ID
ORDER BY ORDER_COUNT DESC LIMIT 1;

-- 5) Show the top 3 most expensive books of 'fantasy' genre:
SELECT * FROM BOOKS 
WHERE GENRE = 'FANTASY'
ORDER BY PRICE DESC LIMIT 3;


-- 6) Retrieve the total quanatiy of books sold by each author:
SELECT B.AUTHOR, SUM(O.QUANTITY) AS TOTAL_BOOKS_SOLD
FROM ORDERS O
JOIN BOOKS B ON O.BOOK_ID=B.BOOK_ID
GROUP BY B.AUTHOR;


-- 7) List the cities where customers who spent over $30 are located:
SELECT DISTINCT C.CITY, TOTAL_AMOUNT
FROM ORDERS O
JOIN CUSTOMERS C ON O.CUSTOMER_ID=C.CUSTOMER_ID
WHERE O.TOTAL_AMOUNT > 30;


-- 8) Find the customer who spent the most on ordes:
SELECT C.CUSTOMERS_ID, C.NAME, sum(O.TOTAL_AMOUNT) AS TOTAL_SPENT
FROM ORDERS O 
JOIN CUSTOMERS C ON O.CUSTOMER_ID = C.CUSTOMERS_ID
GROUP BY C.CUSTOMERS_ID, C.NAME
ORDER BY TOTAL_SPENT DESC LIMIT 1;


-- 9) Calculate the stock remaining after fulfilling all orders:
 SELECT B.BOOK_ID, B.TITLE, B.STOCK, COALESCE(SUM(QUANTITY),0) AS ORDER_QUANTITY
 FROM BOOKS B
 LEFT JOIN ORDERS O ON B.BOOK_ID=O.BOOK_ID
 GROUP BY B.BOOK_ID;krishna@






