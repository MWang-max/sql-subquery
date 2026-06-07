-- FROM subqueries

SELECT 
*
FROM (
    SELECT
        ProductID,
        Price,
        AVG(Price) OVER() AS AvgPrice
        FROM Products
)t
WHERE Price > AvgPrice -- select where price is above average price

SELECT
*,
RANK() OVER(ORDER BY TotalSales DESC) CustomerRank
FROM(
    SELECT
    CustomerID, 
    SUM(Sales) TotalSales
    FROM Orders
    GROUP BY CustomerID
)t

-- SELECT subqueries (must be scalar)

SELECT
    ProductID,
    Product,
    Price, 
    (SELECT 
        COUNT(*) 
        FROM Orders) AS TotalOrders
    FROM Products

-- JOIN subqueries

SELECT
c.*,
o.TotalOrders
FROM Customers AS c
LEFT JOIN (
SELECT
    CustomerID,
    COUNT(*) TotalOrders
    FROM Orders
    GROUP BY CustomerID) o
ON c.CustomerID = o.CustomerID

-- WHERE subqueries

SELECT
    ProductID,
    Price,
    (SELECT AVG(Price) FROM Products) as AvgPrice
    FROM Products
    WHERE Price > (SELECT AVG(Price) FROM Products)

-- IN subqueries

SELECT
    *
    FROM Orders
    WHERE CustomerID IN (
        SELECT 
        CustomerID
        FROM Customers
        WHERE Country = 'Germany'
    )

SELECT
    *
    FROM Orders
    WHERE CustomerID NOT IN (
        SELECT 
        CustomerID
        FROM Customers
        WHERE Country = 'Germany'
    )

-- ANY, ALL subqueries

SELECT
    EmployeeID,
    FirstName,
    Salary
FROM Employees
WHERE Gender = 'F'
AND Salary > ANY(SELECT Salary FROM Employees WHERE Gender = 'M') -- female employees with higher salary than at least one male employee

SELECT
    EmployeeID,
    FirstName,
    Salary
FROM Employees
WHERE Gender = 'F'
AND Salary > ALL(SELECT Salary FROM Employees WHERE Gender = 'M') -- female employees with higher salary than all male employees

-- correlated subquery

SELECT
    *, 
    (SELECT 
    COUNT(*)
    FROM Orders o
    WHERE o.CustomerID = c.CustomerID) TotalSales
FROM Customers AS c

-- EXISTS subquery

SELECT
    *
    FROM Orders as o
    WHERE EXISTS (
        SELECT
        1
        FROM Customers as c
        WHERE Country = 'Germany'
        AND o.CustomerID = c.CustomerID
    )

SELECT
    *
    FROM Orders as o
    WHERE NOT EXISTS (
        SELECT
        2
        FROM Customers as c
        WHERE Country = 'Germany'
        AND o.CustomerID = c.CustomerID
    )