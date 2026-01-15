WITH RankedCustomers AS (
    SELECT 
        c.Name, 
        c.Region, 
        SUM(o.Total_Amount) as Total_Spent,
        DENSE_RANK() OVER (PARTITION BY c.Region ORDER BY SUM(o.Total_Amount) DESC) as Rank
    FROM Customers c
    JOIN Orders o ON c.Customer_ID = o.Customer_ID
    GROUP BY c.Name, c.Region
)
SELECT * FROM RankedCustomers WHERE Rank <= 3;



WITH MonthlySales AS (
    SELECT 
        DATE_TRUNC('month', Order_Date) as Sales_Month, 
        SUM(Total_Amount) as Current_Sales
    FROM Orders
    GROUP BY 1
)
SELECT 
    Sales_Month, 
    Current_Sales,
    LAG(Current_Sales) OVER (ORDER BY Sales_Month) as Previous_Month_Sales,
    ROUND((Current_Sales - LAG(Current_Sales) OVER (ORDER BY Sales_Month)) / LAG(Current_Sales) OVER (ORDER BY Sales_Month) * 100, 2) as Growth_Percent
FROM MonthlySales;