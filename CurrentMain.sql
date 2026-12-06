/*
==================================================
PROJECT: AdventureWorks Sales & Customer Analysis
==================================================
Database: AdventureWorks
Platform: Microsoft SQL Server (T-SQL)

Objective:
Analyze sales performance, customer purchasing
behaviour, revenue trends, and customer segments
to identify useful business insights.

SQL Skills:
JOIN, GROUP BY, HAVING, CASE, Subqueries,
SUM, COUNT, AVG, YEAR, MONTH, TOP

Analysis: 6 areas covering customers, products,
sales territories, and monthly revenue.
==================================================
*/


-- Analysis 1: Top 10 customers by total spending
SELECT TOP 10
    h.CustomerID,
    COUNT(*) AS total_orders,
    ROUND(SUM(h.SubTotal), 2) AS total_spent,
    ROUND(AVG(h.SubTotal), 2) AS avg_order_value
FROM Sales.SalesOrderHeader AS h
GROUP BY h.CustomerID
ORDER BY total_spent DESC;

-- Analysis 2A: List customers with multiple orders
SELECT
    CustomerID,
    COUNT(*) AS total_orders
FROM Sales.SalesOrderHeader
GROUP BY CustomerID
HAVING COUNT(*) > 1
ORDER BY total_orders DESC;

-- Analysis 2B: Count repeat customers
SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT CustomerID
    FROM Sales.SalesOrderHeader
    GROUP BY CustomerID
    HAVING COUNT(*) > 1
) AS repeat_list;

-- Analysis 3: Top 5 territories by product sales
SELECT TOP 5
    t.Name AS Territory,
    SUM(h.SubTotal) AS Total_Revenue
FROM Sales.SalesOrderHeader AS h
JOIN Sales.SalesTerritory AS t
    ON t.TerritoryID = h.TerritoryID
GROUP BY t.Name
ORDER BY Total_Revenue DESC;

-- Analysis 4: Product categories by sales
SELECT
    pc.Name AS Category,
    SUM(d.LineTotal) AS Total_Revenue
FROM Sales.SalesOrderDetail AS d
JOIN Production.Product AS p
    ON d.ProductID = p.ProductID
JOIN Production.ProductSubcategory AS ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
JOIN Production.ProductCategory AS pc
    ON ps.ProductCategoryID = pc.ProductCategoryID
GROUP BY pc.Name
ORDER BY Total_Revenue DESC;

-- Analysis 5: Monthly product sales trend
SELECT
    YEAR(OrderDate) AS Sales_Year,
    MONTH(OrderDate) AS Sales_Month,
    SUM(SubTotal) AS Total_Revenue
FROM Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY Sales_Year, Sales_Month;

-- Analysis 6: Customer segments by total spend
SELECT
    CustomerID,
    SUM(SubTotal) AS Total_Spent,
    CASE
        WHEN SUM(SubTotal) >= 100000 THEN 'High Value'
        WHEN SUM(SubTotal) >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Customer_Segment
FROM Sales.SalesOrderHeader
GROUP BY CustomerID
ORDER BY Total_Spent DESC;

