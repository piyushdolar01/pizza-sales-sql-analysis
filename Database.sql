CREATE DATABASE sqldatabase;

USE sqldatabase;

CREATE TABLE Orders_piyush(
OrderID INT PRIMARY KEY ,
CustomerID	INT,
OrderDate DATE 
);

CREATE TABLE Customers_piyush (
CustomerID INT PRIMARY KEY,
CustomerName VARCHAR(50) NOT NULL,
ContactName VARCHAR(50) NOT NULL,
Country VARCHAR(50) NOT NULL
);

INSERT INTO Orders_piyush (OrderID,CustomerID,OrderDate) 
VALUES
(10308, 2, 	'1996-09-18'),
(10309, 37, '1996-09-19'),
(10310, 77, '1996-09-20');

INSERT INTO Customers_piyush (CustomerID, CustomerName, ContactName, Country)
value
(1, 'Alfreds Futterkiste', 'Maria Anders', 'Germany'),
(2, 'Ana Trujillo Emparedados y helados', 'Ana Trujillo', 'Mexico'),
(3, 'Antonio Moreno Taquería', 'Antonio Moreno', 'Mexico');

SELECT * FROM Orders_piyush;
SELECT * FROM Customers_piyush;

SELECT Orders_piyush.OrderID, Customers_piyush.CustomerName, Orders_piyush.OrderDate
FROM Orders_piyush
INNER JOIN Customers_piyush ON Orders_piyush.CustomerID=Customers_piyush.CustomerID;
