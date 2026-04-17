CREATE DATABASE RESTORANTDB;
USE RESTORANTDB;
CREATE TABLE Categories(
	Id INT PRIMARY KEY IDENTITY,
	Name NVARCHAR(50)
);

CREATE TABLE Meals(
	Id INT PRIMARY KEY IDENTITY,
	Name NVARCHAR(50),
	CategoryId INT,
	FOREIGN KEY (CategoryId) REFERENCES Categories(Id)
);

INSERT INTO Categories (Name) VALUES 
('Fast Food'),
('Şirniyyatlar'),
('İçkilər'),
('Salatlar');

INSERT INTO Meals (Name, CategoryId)
VALUES 
('Sandwich', 1),
('Taco', 1),
('Ice Cream', 2),
('Cola', 3),
('Unknown Meal 1', NULL),
('Unknown Meal 2', NULL);

SELECT Meals.Name AS Meal, Categories.Name AS Category
FROM Meals
INNER JOIN Categories
ON Meals.CategoryId = Categories.Id;

SELECT Meals.Name AS Meal, Categories.Name AS Category
FROM Meals
LEFT JOIN Categories
ON Meals.CategoryId = Categories.Id;

SELECT Meals.Name AS Meal, Categories.Name AS Category
FROM Meals
RIGHT JOIN Categories
ON Meals.CategoryId = Categories.Id;

SELECT * FROM Meals
WHERE CategoryId IS NULL;

SELECT Categories.*
FROM Categories
LEFT JOIN Meals
ON Meals.CategoryId = Categories.Id
WHERE Meals.Id IS NULL;

SELECT Meals.Name AS Meal, Categories.Name AS Category
FROM Meals
FULL OUTER JOIN Categories
ON Meals.CategoryId = Categories.Id;