/******************************************************************************
NAME: EC_IT143_W5.2_Simpsons_am.sql
PURPOSE: Answer four Week 5.2 questions about the Simpsons data set.

MODIFICATION LOG:
Ver   Date         Author               Description
----- ------------ -------------------- ---------------------------------------
1.0   12/02/2026   Alexsander Machado   Week 5.2 analysis.

RUNTIME:
Run in SSMS against EC_IT143_DA.

NOTES:
Each question includes its original author. Card transactions are matched
to employment records by name. Spending totals use signed recorded amounts.
Question 4 uses the full transaction history and includes ties.
******************************************************************************/

USE [ EC_IT143_DA];
GO

SET NOCOUNT ON;

-- Clear any temporary table left by an interrupted run in this session.
DROP TABLE IF EXISTS #Transactions;
-- Transaction totals use signed amounts as recorded.
SELECT TRY_CONVERT(date, [Date]) AS transaction_date,
       [Description] AS transaction_description, [Card_Member] AS cardholder,
       [Category] AS category, TRY_CONVERT(decimal(19, 4), [Amount]) AS amount
INTO #Transactions
FROM dbo.Planet_Express;

DECLARE @LatestDate date, @LatestMonth date, @LatestYear date;
SELECT @LatestDate = MAX(transaction_date) FROM #Transactions;
SET @LatestMonth = DATEFROMPARTS(YEAR(@LatestDate), MONTH(@LatestDate), 1);
SET @LatestYear = DATEFROMPARTS(YEAR(@LatestDate), 1, 1);

-- 1. Alexsander Machado
-- Which departments had the highest total recorded card transaction amounts
-- in the most recent month? Show department, total, and transaction count.
SELECT f.[Department] AS department, SUM(t.amount) AS total_amount,
       COUNT(*) AS transaction_count
FROM #Transactions AS t
JOIN dbo.Family_Data AS f ON f.[Name] = t.cardholder
WHERE t.transaction_date >= @LatestMonth
  AND t.transaction_date < DATEADD(month, 1, @LatestMonth)
GROUP BY f.[Department]
ORDER BY total_amount DESC, department;

-- 2. Alexsander Machado
-- Which categories had the highest recorded amounts within each department
-- in the latest year? Show total amount and number of cardholders.
WITH CategoryTotals AS (
    SELECT f.[Department] AS department, t.category, SUM(t.amount) AS total_amount,
           COUNT(DISTINCT t.cardholder) AS cardholder_count
    FROM #Transactions AS t
    JOIN dbo.Family_Data AS f ON f.[Name] = t.cardholder
    WHERE t.transaction_date >= @LatestYear
      AND t.transaction_date < DATEADD(year, 1, @LatestYear)
      AND t.amount IS NOT NULL
    GROUP BY f.[Department], t.category
),
RankedCategories AS (
    SELECT department, category, total_amount, cardholder_count,
           DENSE_RANK() OVER (PARTITION BY department ORDER BY total_amount DESC) AS spending_rank
    FROM CategoryTotals
)
SELECT department, category, total_amount, cardholder_count
FROM RankedCategories
WHERE spending_rank = 1
ORDER BY department, category;

-- 3. Alexsander Machado
-- Which cardholders recorded transactions after their termination date?
-- Show the name, department, dates, description, and amount.
SELECT f.[Name] AS cardholder, f.[Department] AS department,
       d.termination_date, t.transaction_date, t.transaction_description, t.amount
FROM #Transactions AS t
JOIN dbo.Family_Data AS f ON f.[Name] = t.cardholder
CROSS APPLY (VALUES (TRY_CONVERT(date,
    NULLIF(LTRIM(RTRIM(CONVERT(nvarchar(50), f.[Termination_Date], 23))), N'')
))) AS d(termination_date)
WHERE t.transaction_date > d.termination_date
ORDER BY t.transaction_date, cardholder;

-- 4. Cecilia Chimbwa, Week 4.3 Collaboration Corner
-- When joining Family_Data and Planet_Express, which Dept has the highest
-- total Amount spent, and which Category makes up the largest portion of
-- their spending?
WITH CategoryTotals AS (
    SELECT f.[Department] AS department,
           t.category,
           SUM(t.amount) AS category_total
    FROM #Transactions AS t
    JOIN dbo.Family_Data AS f ON f.[Name] = t.cardholder
    WHERE t.amount IS NOT NULL
      AND f.[Department] IS NOT NULL
    GROUP BY f.[Department], t.category
),
DepartmentTotals AS (
    SELECT department, category, category_total,
           SUM(category_total) OVER (PARTITION BY department) AS department_total,
           DENSE_RANK() OVER (
               PARTITION BY department ORDER BY category_total DESC
           ) AS category_rank
    FROM CategoryTotals
),
RankedDepartments AS (
    SELECT department, category, category_total, department_total, category_rank,
           DENSE_RANK() OVER (ORDER BY department_total DESC) AS department_rank
    FROM DepartmentTotals
)
SELECT department, department_total, category AS top_category, category_total,
       CAST(100.0 * CAST(category_total AS decimal(28, 4))
            / NULLIF(CAST(department_total AS decimal(28, 4)), 0)
            AS decimal(19, 2)) AS percent_of_department_total
FROM RankedDepartments
WHERE department_rank = 1 AND category_rank = 1
ORDER BY department, top_category;

DROP TABLE #Transactions;
