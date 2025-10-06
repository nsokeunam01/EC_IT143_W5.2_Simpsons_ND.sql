/* 
EC_IT143_W5.2_Simpsons_ND.sql
Author: Nsokeunam David
Community: Simpsons Credit Card Transactions
Date: 2025-10-06
*/

USE Simpsons;
GO

------------------------------------------------------------
-- Question 5 (From: Me)
-- What are the top five merchant categories where customers spend the most each quarter?
------------------------------------------------------------
SELECT 
    m.Category,
    DATEPART(QUARTER, t.Date) AS Quarter,
    SUM(t.Amount) AS TotalSpent
FROM dbo.Transactions AS t
JOIN dbo.Merchants AS m ON t.MerchantID = m.MerchantID
GROUP BY m.Category, DATEPART(QUARTER, t.Date)
ORDER BY TotalSpent DESC;

------------------------------------------------------------
-- Question 6 (From: Me)
-- Which age group shows the most consistent payment patterns across regions?
------------------------------------------------------------
SELECT 
    c.Age,
    c.Region,
    COUNT(t.TransactionID) AS TotalTransactions,
    AVG(t.Amount) AS AvgAmount
FROM dbo.Customers AS c
JOIN dbo.Transactions AS t ON c.CustomerID = t.CustomerID
GROUP BY c.Age, c.Region
ORDER BY AvgAmount DESC;

------------------------------------------------------------
-- Question 7 (From: Peer Student)
-- Are there specific times of day when fraudulent transactions are more likely to occur?
------------------------------------------------------------
SELECT 
    DATEPART(HOUR, t.Time) AS HourOfDay,
    COUNT(t.TransactionID) AS FraudCount
FROM dbo.Transactions AS t
WHERE t.FraudFlag = 1
GROUP BY DATEPART(HOUR, t.Time)
ORDER BY FraudCount DESC;

------------------------------------------------------------
-- Question 8 (From: Me)
-- How do customers’ credit scores relate to their average monthly spending?
------------------------------------------------------------
SELECT 
    c.CreditScore,
    DATEPART(MONTH, t.Date) AS Month,
    AVG(t.Amount) AS AvgMonthlySpend
FROM dbo.Customers AS c
JOIN dbo.Transactions AS t ON c.CustomerID = t.CustomerID
GROUP BY c.CreditScore, DATEPART(MONTH, t.Date)
ORDER BY AvgMonthlySpend DESC;
