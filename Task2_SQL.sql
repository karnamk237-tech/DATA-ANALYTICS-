USE karthik;

SELECT *
FROM `sample - superstore (2)`
LIMIT 5;

RENAME TABLE `sample - superstore (2)`
TO superstore;

USE karthik;

SELECT * FROM superstore LIMIT 5;
SELECT SUM(Sales) AS Total_Sales
FROM superstore;
SELECT Category,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category;

SELECT Region,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region;

USE karthik;

SELECT `Product Name`,
       SUM(Sales) AS TotalSales
FROM superstore
GROUP BY `Product Name`
ORDER BY TotalSales DESC
LIMIT 5;

SELECT `Customer Name`,
       SUM(Sales) AS TotalSpent
FROM superstore
GROUP BY `Customer Name`
ORDER BY TotalSpent DESC
LIMIT 10;

SELECT *
FROM superstore
WHERE Sales >
(
    SELECT AVG(Sales)
    FROM superstore
);

WITH category_sales AS
(
    SELECT Category,
           SUM(Sales) AS TotalSales
    FROM superstore
    GROUP BY Category
)
SELECT *
FROM category_sales;

SELECT `Product Name`,
       Sales,
       RANK() OVER (ORDER BY Sales DESC) AS SalesRank
FROM superstore;
