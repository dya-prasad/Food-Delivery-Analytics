USE food_delivery_db;

select * from foods_delivery_fix;
SELECT COUNT(*) FROM foods_delivery_fix;
DESCRIBE foods_delivery_fix;
SELECT
City, Restaurant, `Food Category`,
`Order Amount`, `Delivery Time (min)`,
`Customer Rating`, `Delivery Status`,
`Payment Mode`,
COUNT(*) AS Duplicate_Count
FROM foods_delivery_fix
GROUP BY
City, Restaurant, `Food Category`,
`Order Amount`, `Delivery Time (min)`,
`Customer Rating`, `Delivery Status`,
`Payment Mode`
HAVING COUNT(*) > 1;

SELECT
COUNT(*) AS Total_Records,
SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS Missing_City,
SUM(CASE WHEN Restaurant IS NULL THEN 1 ELSE 0 END) AS Missing_Restaurant,
SUM(CASE WHEN `Order Amount` IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Amount,
SUM(CASE WHEN `Delivery Time (min)` IS NULL THEN 1 ELSE 0 END) AS Missing_Delivery_Time,
SUM(CASE WHEN `Customer Rating` IS NULL THEN 1 ELSE 0 END) AS Missing_Rating
FROM foods_delivery_fix;

SELECT `Delivery Status`,
COUNT(*) AS Total_Orders
FROM foods_delivery_fix
GROUP BY `Delivery Status`;

SELECT `Payment Mode`,
COUNT(*) AS Total_Orders
FROM foods_delivery_fix
GROUP BY `Payment Mode`
ORDER BY Total_Orders DESC;

SELECT `Food Category`,
COUNT(*) AS Total_Orders
FROM foods_delivery_fix
GROUP BY `Food Category`
ORDER BY Total_Orders DESC;

SELECT
ROUND(AVG(`Order Amount`),2) AS Average_Order_Amount
FROM foods_delivery_fix;

SELECT
ROUND(AVG(`Delivery Time (min)`),2) AS Average_Delivery_Time
FROM foods_delivery_fix
WHERE `Delivery Time (min)` IS NOT NULL;

SELECT
ROUND(AVG(`Customer Rating`),2) AS Average_Customer_Rating
FROM foods_delivery_fix
WHERE `Customer Rating` IS NOT NULL;

SELECT City,
COUNT(*) AS Total_Orders
FROM foods_delivery_fix
GROUP BY City
ORDER BY Total_Orders DESC;

SELECT Restaurant,
COUNT(*) AS Total_Orders
FROM foods_delivery_fix
GROUP BY Restaurant
ORDER BY Total_Orders DESC;

SELECT
`Delivery Status`,
ROUND(AVG(`Customer Rating`),2) AS Average_Rating
FROM foods_delivery_fix
WHERE `Customer Rating` IS NOT NULL
GROUP BY `Delivery Status`;

SELECT
`Delivery Status`,
ROUND(AVG(`Delivery Time (min)`),2) AS Average_Delivery_Time
FROM foods_delivery_fix
WHERE `Delivery Time (min)` IS NOT NULL
GROUP BY `Delivery Status`;

SELECT
City,
ROUND(AVG(`Order Amount`),2) AS Average_Order_Amount
FROM foods_delivery_fix
GROUP BY City
ORDER BY Average_Order_Amount DESC;

SELECT
`Food Category`,
ROUND(SUM(`Order Amount`),2) AS Total_Revenue
FROM foods_delivery_fix
WHERE `Delivery Status` = 'Delivered'
GROUP BY `Food Category`
ORDER BY Total_Revenue DESC;

SELECT
COUNT(*) AS Total_Orders,
SUM(CASE WHEN `Delivery Status` = 'Delivered' THEN 1 ELSE 0 END) AS Delivered_Orders,
SUM(CASE WHEN `Delivery Status` = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled_Orders,
ROUND(AVG(`Order Amount`),2) AS Average_Order_Amount,
ROUND(AVG(`Delivery Time (min)`),2) AS Average_Delivery_Time,
ROUND(AVG(`Customer Rating`),2) AS Average_Customer_Rating
FROM foods_delivery_fix;

SELECT
`ï»¿Order ID`,
`Order Date`,
`Customer ID`,
City,
Restaurant,
`Food Category`,
`Order Amount`,
`Delivery Time (min)`,
`Customer Rating`,
`Delivery Status`,
`Payment Mode`,
COUNT(*) AS Duplicate_Count
FROM foods_delivery_fix
GROUP BY
`ï»¿Order ID`,
`Order Date`,
`Customer ID`,
City,
Restaurant,
`Food Category`,
`Order Amount`,
`Delivery Time (min)`,
`Customer Rating`,
`Delivery Status`,
`Payment Mode`
HAVING COUNT(*) > 1;

SELECT
DATE(`Order Date`) AS Order_Date,
COUNT(*) AS Total_Orders
FROM foods_delivery_fix
GROUP BY DATE(`Order Date`)
ORDER BY Order_Date;

SELECT
`Customer ID`,
COUNT(*) AS Total_Orders,
ROUND(SUM(`Order Amount`),2) AS Total_Amount
FROM foods_delivery_fix
GROUP BY `Customer ID`
ORDER BY Total_Orders DESC
LIMIT 10;







