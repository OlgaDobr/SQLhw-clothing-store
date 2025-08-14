ATTACH DATABASE 'clothing store.db';

-- 1. Таблица Customers (Покупатели)
CREATE TABLE Customers (
    CustomerID INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    Email TEXT UNIQUE NOT NULL,
    Phone TEXT NOT NULL,
    Address TEXT NOT NULL,
    RegistrationDate DATETIME DEFAULT CURRENT_TIMESTAMP);

INSERT INTO Customers (FirstName, LastName, Email, Phone, Address) VALUES
('Иван', 'Иванов', 'ivan.ivanov@example.com', '+79001234567', 'Москва, ул. Тверская, 1'),
('Петр', 'Петров', 'petr.petrov@example.com', '+79012345678', 'Санкт-Петербург, Невский пр., 2'),
('Елена', 'Сидорова', 'elena.sidorova@example.com', '+79023456789', 'Екатеринбург, ул. Ленина, 3');


-- 2. Таблица Orders (Заказы)
    CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY AUTOINCREMENT,
    CustomerID INTEGER NOT NULL,
    OrderDate DATE TIME NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    OrderStatus TEXT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID));

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, OrderStatus) VALUES
(1, '2025-07-05', 1500.00, 'Completed'),
(2, '2025-07-23', 2200.00, 'Processing'),
(1, '2025-08-01', 800.00, 'Shipped');



-- 3. Таблица Products (Товары)
CREATE TABLE Products (
    ProductID INTEGER PRIMARY KEY AUTOINCREMENT,
    ProductName TEXT NOT NULL,
    Description TEXT NOT NULL,
    CategoryID INTEGER NOT NULL,
    BrandID INTEGER NOT NULL,
    UnitPrice DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    FOREIGN KEY (BrandID) REFERENCES Brands(BrandID));

INSERT INTO Products (ProductName, Description, CategoryID, BrandID, UnitPrice) VALUES
('Футболка мужская', 'Хлопковая футболка', 1, 1, 500.00),
('Кроссовки беговые', 'Легкие кроссовки для бега', 2, 2, 1200.00),
('Джинсы женские', 'Классические джинсы', 1, 3, 1800.00);



-- 4. Таблица OrderItems (Элементы заказа)
CREATE TABLE OrderItems (
    OrderItemID INTEGER PRIMARY KEY AUTOINCREMENT,
    OrderID INTEGER NOT NULL,
    ProductID INTEGER NOT NULL,
    Quantity INTEGER NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID));

INSERT INTO OrderItems (OrderID, ProductID, Quantity, Price) VALUES
(1, 1, 2, 500.00),
(1, 2, 1, 1200.00),
(2, 3, 1, 1800.00);


-- 5. Таблица Categories (Категории)
CREATE TABLE Categories (
    CategoryID INTEGER PRIMARY KEY AUTOINCREMENT,
    CategoryName TEXT NOT NULL UNIQUE);

INSERT INTO Categories (CategoryName) VALUES
('Одежда'),
('Обувь'),
('Аксессуары');


-- 6. Таблица Brands (Бренды)
CREATE TABLE Brands (
    BrandID INTEGER PRIMARY KEY AUTOINCREMENT,
    BrandName TEXT NOT NULL UNIQUE);

INSERT INTO Brands (BrandName) VALUES
('Adidas'),
('Nike'),
('Zara');


-- 7. Таблица Suppliers (Поставщики)
CREATE TABLE Suppliers (
    SupplierID INTEGER PRIMARY KEY AUTOINCREMENT,
    SupplierName TEXT NOT NULL,
    ContactPerson TEXT NOT NULL,
    Phone TEXT NOT NULL,
    Email TEXT NOT NULL,
    Address TEXT NOT NULL);

INSERT INTO Suppliers (SupplierName, ContactPerson, Phone, Email, Address) VALUES
('ООО "Текстиль"', 'Иванов И.И.', '+74951234567', 'textil@example.com', 'Москва, склад 1'),
('ИП Петров', 'Петров П.П.', '+78122345678', 'petrov@example.com', 'Санкт-Петербург, склад 2');



-- 8. Таблица ProductSupplies (Поставки товаров)
CREATE TABLE ProductSupplies (
    SupplyID INTEGER PRIMARY KEY AUTOINCREMENT,
    ProductID INTEGER NOT NULL,
    SupplierID INTEGER NOT NULL,
    SupplyDate DATE NOT NULL,
    Quantity INTEGER NOT NULL,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID));

INSERT INTO ProductSupplies (ProductID, SupplierID, SupplyDate, Quantity) VALUES
(1, 1, '2023-10-26', 100),
(2, 2, '2023-10-27', 50);



-- 9. Таблица Sizes (Размеры)
CREATE TABLE Sizes (
    SizeID INTEGER PRIMARY KEY AUTOINCREMENT,
    SizeName TEXT NOT NULL UNIQUE);

INSERT INTO Sizes (SizeName) VALUES
('S'),
('M'),
('L'),
('XL');


-- 10. Таблица Colors (Цвета)
CREATE TABLE Colors (
    ColorID INTEGER PRIMARY KEY AUTOINCREMENT,
    ColorName TEXT NOT NULL UNIQUE);

INSERT INTO Colors (ColorName) VALUES
('Red'),
('Blue'),
('Black'),
('White');



-- 11. Таблица ProductVariants (Варианты товаров)
CREATE TABLE ProductVariants (
    VariantID INTEGER PRIMARY KEY AUTOINCREMENT,
    ProductID INTEGER NOT NULL,
    SizeID INTEGER NOT NULL,
    ColorID INTEGER NOT NULL,
    QuantityInStock INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (SizeID) REFERENCES Sizes(SizeID),
    FOREIGN KEY (ColorID) REFERENCES Colors(ColorID),
    UNIQUE (ProductID, SizeID, ColorID));

INSERT INTO ProductVariants (ProductID, SizeID, ColorID, QuantityInStock) VALUES
(1, 1, 3, 20), -- Футболка мужская, S, Black, 20 штук
(1, 2, 3, 15), -- Футболка мужская, M, Black, 15 штук
(2, 3, 4, 10), -- Кроссовки беговые, L, White, 10 штук
(3, 2, 1, 5);  -- Джинсы женские, M, Red, 5 штук


Описание связей:
•	Customers 1:M Orders: Один покупатель может сделать много заказов.
•	Orders 1:M OrderItems: Один заказ содержит много элементов заказа.
•	Products 1:M OrderItems: Один товар может быть включен во много элементов заказа.
•	Products 1:M ProductSupplies: Один товар может поставляться многими поставщиками.
•	Suppliers 1:M ProductSupplies: Один поставщик может поставлять много товаров.
•	Products 1:1 ProductVariants: Один товар имеет много вариантов (размер/цвет).
•	Categories 1:M Products: Одна категория содержит много товаров.
•	Brands 1:M Products: Один бренд представляет много товаров.
•	Products 1:M ProductVariants: Один товар имеет разные варианты (размер, цвет).
•	Sizes 1:M ProductVariants: Один размер может быть у многих вариантов товаров.
•	Colors 1:M ProductVariants: Один цвет может быть у многих вариантов товаров.


--Триггер
--Этот триггер автоматически обновляет общую сумму заказа (TotalAmount) при добавлении нового элемента заказа (OrderItems).

CREATE TRIGGER UpdateOrderTotal
AFTER INSERT ON OrderItems
FOR EACH ROW
BEGIN UPDATE Orders
SET TotalAmount = (SELECT SUM(Price * Quantity) FROM OrderItems WHERE OrderID = NEW.OrderID)
WHERE OrderID = NEW.OrderID;
END;


--5 простых запросов:

--1. Получить список всех покупателей:
SELECT * FROM Customers;

--2.	Получить список всех товаров:
SELECT * FROM Products;

--3.	Получить список всех заказов:
SELECT * FROM Orders;

--4.	Получить список всех категорий товаров:
SELECT * FROM Categories;

--5.	Получить список всех брендов:
SELECT * FROM Brands;


--1 вложенный запрос:

--Получить список товаров, цена которых выше средней цены всех товаров:
SELECT * FROM Products
WHERE UnitPrice > (SELECT AVG(UnitPrice) FROM Products);


--5 запросов с JOIN:

--1.	Получить список заказов с информацией о покупателях:
SELECT Orders.OrderID, Customers.FirstName, Customers.LastName, Orders.OrderDate, Orders.TotalAmount
FROM Orders
JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

--2.	Получить список товаров с информацией о категориях:
SELECT Products.ProductName, Categories.CategoryName
FROM Products
JOIN Categories ON Products.CategoryID = Categories.CategoryID;

--3.	Получить список товаров с информацией о брендах:
SELECT Products.ProductName, Brands.BrandName
FROM Products
JOIN Brands ON Products.BrandID = Brands.BrandID;

--4.	Получить список элементов заказа с информацией о товарах:
SELECT OrderItems.OrderItemID, Products.ProductName, OrderItems.Quantity, OrderItems.Price
FROM OrderItems
JOIN Products ON OrderItems.ProductID = Products.ProductID;

--5.	Получить список товаров и их поставщиков:
SELECT p.ProductName, s.SupplierName, ps.SupplyDate, ps.Quantity
FROM Products p
JOIN ProductSupplies ps ON p.ProductID = ps.ProductID
JOIN Suppliers s ON ps.SupplierID = s.SupplierID;


--5 агрегатных запросов:

--1.	Посчитать общее количество заказов:
SELECT COUNT(*) FROM Orders;

--2.	Посчитать общую сумму всех заказов:
SELECT SUM(TotalAmount) FROM Orders;

--3.	Найти среднюю цену товара:
SELECT AVG(UnitPrice) FROM Products;

--4.	Найти максимальную цену товара:
SELECT MAX(UnitPrice) FROM Products;

--5.	Посчитать количество товаров в каждой категории:
SELECT Categories.CategoryName, COUNT(Products.ProductID) AS NumberOfProducts
FROM Categories
LEFT JOIN Products ON Categories.CategoryID = Products.CategoryID
GROUP BY Categories.CategoryName;






