SELECT * FROM Products
SELECT * FROM Categories
SELECT * FROM Customers
SELECT * FROM Orders;

SELECT CU.Name AS CustomerName, O.ProductId,O.Quantity
FROM Orders O
INNER JOIN Customers CU
ON O.CustomerId = CU.Id;

SELECT CU.Name AS CustomerName, P.Name AS ProductName, O.Quantity
FROM Orders O
INNER JOIN Customers CU
ON O.CustomerId = CU.Id
INNER JOIN Products P
ON O.ProductId = P.Id;
-- Categories(Id, Name)
-- Products(Id, Name, Price, CategoryId -> Categories.Id)
-- Customers(Id, Name, Phone)
-- Orders(Id, CustomerId -> Customers.Id, ProductId -> Products.Id, Quantity)

select Name 
from Customers
where Id not in (select CustomerId from Orders);

create table Employees(
Id int primary KEY IDENTITY (1,1),
Name NVARCHAR (50) NOT NULL,
ManagerId int foreign key references Employees(Id)
);
INSERT INTO Employees (Name, ManagerId)
VALUES ('Mohamed', NULL),
       ('Ali', 1),
       ('Mona', 1),
       ('Hany', 2),
       ('Nour', 2);

SELECT * FROM Employees;

SELECT E.Name AS Employee, M.Name AS Manager
FROM Employees E
left JOIN Employees M
ON E.ManagerId = M.Id;

SELECT Name,'customer' as type FROM Customers
UNION
SELECT Name,'emploee' as kind FROM Employees;

UPDATE Products SET Price = 500 WHERE Id = 5;

SELECT Name, Price,
   DENSE_RANK () OVER (ORDER BY Price DESC) AS DenseRnk 
FROM Products;

UPDATE Products SET Price = 300 WHERE Id = 5;
