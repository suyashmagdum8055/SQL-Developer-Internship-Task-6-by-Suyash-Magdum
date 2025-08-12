USE ECommerce_DB;

select * from customer2;
SELECT 
    Name,
    (SELECT SUM(Amount) 
     FROM Orders4 
     WHERE Orders4.CustomerID = Customer2.CustomerID) AS Total_Spent
FROM Customer2;

-- ✅ 2. Subquery in WHERE: Find customers who have placed at least one order above 5000
SELECT *
FROM Customer2
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders4
    WHERE Amount > 5000
);

-- ✅ 3. Subquery in  Average order value per customer
SELECT 
    sub.CustomerID,
    sub.Total_Orders,
    sub.Avg_Order_Amount
FROM (
    SELECT CustomerID, 
           COUNT(*) AS Total_Orders, 
           AVG(Amount) AS Avg_Order_Amount
    FROM Orders4
    GROUP BY CustomerID
) AS sub;

USE ECommerceDB;

--  Product table
CREATE TABLE Product2 (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT DEFAULT 0,
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

CREATE TABLE Category (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL
);


INSERT INTO Category (CategoryName) VALUES
('Electronics'),
('Clothing'),
('Books');


-- Insert sample products
INSERT INTO Product2 (ProductName, Price, Stock, CategoryID) VALUES
('Laptop', 59999.99, 10, 1),   
('T-Shirt', 799.99, 50, 2),    
('Novel Book', 399.99, 30, 3); 

-- ✅ 4. Subquery in SELECT Products with their category name (without join)
SELECT 
    ProductName,
    (SELECT CategoryName 
     FROM Category 
     WHERE Category.CategoryID = Product2.CategoryID) AS Category_Name
FROM Product2;

-- ✅ 5. Subquery in WHERE Orders with total amount greater than average order value
SELECT *
FROM Orders4
WHERE TotalAmount > (
    SELECT AVG(TotalAmount) FROM Orders4
);

-- ✅ 6. Subquery in FROM: Top 3 customers by spending
SELECT *
FROM (
    SELECT CustomerID, SUM(Amount) AS Total_Spent
    FROM Orders4
    GROUP BY CustomerID
    ORDER BY Total_Spent DESC
    LIMIT 3
) AS Top_Customers;
