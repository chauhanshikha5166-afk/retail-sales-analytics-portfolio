-- Retail Sales Performance Analysis | SQL Server
-- Practice dataset: 240 fictional retail orders from 2025. Import sales-data.csv to dbo.Sales first.

-- Create dbo.Sales in the CSV's column order using these types:
-- OrderID varchar(20), OrderDate date, Region varchar(20), Product varchar(100),
-- Category varchar(50), UnitsSold int, UnitPrice decimal(10,2),
-- DiscountPct decimal(5,4), UnitCost decimal(10,2)

CREATE OR ALTER VIEW dbo.vw_SalesAnalysis AS
SELECT OrderID, OrderDate, Region, Product, Category, UnitsSold, UnitPrice,
       DiscountPct, UnitCost,
       CAST(UnitsSold * UnitPrice * (1 - DiscountPct) AS decimal(12,2)) AS Revenue,
       CAST(UnitsSold * UnitCost AS decimal(12,2)) AS TotalCost,
       CAST(UnitsSold * (UnitPrice * (1 - DiscountPct) - UnitCost) AS decimal(12,2)) AS GrossProfit
FROM dbo.Sales;
GO

-- 1. Monthly revenue and gross profit
SELECT YEAR(OrderDate) AS SalesYear, MONTH(OrderDate) AS SalesMonth,
       SUM(Revenue) AS Revenue, SUM(GrossProfit) AS GrossProfit,
       CAST(100.0 * SUM(GrossProfit) / NULLIF(SUM(Revenue),0) AS decimal(5,2)) AS GrossMarginPct
FROM dbo.vw_SalesAnalysis
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY SalesYear, SalesMonth;

-- 2. Compare regions
SELECT Region, COUNT(*) AS Orders, SUM(UnitsSold) AS UnitsSold,
       SUM(Revenue) AS Revenue, SUM(GrossProfit) AS GrossProfit
FROM dbo.vw_SalesAnalysis
GROUP BY Region
ORDER BY Revenue DESC;

-- 3. Rank products by revenue
SELECT Product, Category, SUM(UnitsSold) AS UnitsSold,
       SUM(Revenue) AS Revenue, SUM(GrossProfit) AS GrossProfit,
       DENSE_RANK() OVER (ORDER BY SUM(Revenue) DESC) AS RevenueRank
FROM dbo.vw_SalesAnalysis
GROUP BY Product, Category
ORDER BY RevenueRank;

-- 4. Compare discounted and full-price orders
SELECT CASE WHEN DiscountPct > 0 THEN 'Discounted' ELSE 'No discount' END AS DiscountType,
       COUNT(*) AS Orders, SUM(Revenue) AS Revenue, SUM(GrossProfit) AS GrossProfit
FROM dbo.vw_SalesAnalysis
GROUP BY CASE WHEN DiscountPct > 0 THEN 'Discounted' ELSE 'No discount' END;
