/******************************************************************************
NAME: EC_IT143_W5.2_MyFC_am.sql
PURPOSE: Answer four Week 5.2 questions about the MyFC data set.

MODIFICATION LOG:
Ver   Date         Author               Description
----- ------------ -------------------- ---------------------------------------
1.0   12/02/2026   Alexsander Machado   Week 5.2 analysis.

RUNTIME:
Run in SSMS against the MyFC database.

NOTES:
Each question includes its original author. Monthly payroll comparisons use
the latest recorded snapshot for each reporting month.
******************************************************************************/

USE [MyFC];
GO

-- Use the latest recorded snapshot in each month. Salary is month-to-date.
SELECT DATEFROMPARTS(YEAR(as_of_date), MONTH(as_of_date), 1) AS reporting_month,
       MAX(as_of_date) AS snapshot_date
INTO #ReportingMonths
FROM dbo.tblPlayerFact
WHERE as_of_date IS NOT NULL
GROUP BY YEAR(as_of_date), MONTH(as_of_date);

DECLARE @LatestMonth date, @PreviousMonth date;
SELECT @LatestMonth = MAX(reporting_month) FROM #ReportingMonths;
SELECT @PreviousMonth = MAX(reporting_month)
FROM #ReportingMonths
WHERE reporting_month < @LatestMonth;

-- 1. Alexsander Machado
-- Which teams had the highest total recorded player salaries in the latest
-- reporting month? Show team ID, player count, and total monthly salary.
SELECT p.t_id AS team_id,
       COUNT(DISTINCT f.pl_id) AS player_count,
       SUM(CAST(f.mtd_salary AS decimal(19, 4))) AS total_monthly_salary
FROM dbo.tblPlayerFact AS f
JOIN dbo.tblPlayerDim AS p ON p.pl_id = f.pl_id
JOIN #ReportingMonths AS m ON m.snapshot_date = f.as_of_date
WHERE m.reporting_month = @LatestMonth AND f.mtd_salary IS NOT NULL
GROUP BY p.t_id
ORDER BY total_monthly_salary DESC, team_id;

-- 2. Alexsander Machado
-- Which players had the largest increases between their first and most
-- recent recorded monthly salaries? Show names, teams, dates, and amounts.
WITH SalaryHistory AS (
    SELECT f.pl_id, f.as_of_date,
           CAST(f.mtd_salary AS decimal(19, 4)) AS monthly_salary,
           ROW_NUMBER() OVER (PARTITION BY f.pl_id ORDER BY f.as_of_date) AS first_row,
           ROW_NUMBER() OVER (PARTITION BY f.pl_id ORDER BY f.as_of_date DESC) AS last_row
    FROM dbo.tblPlayerFact AS f
    JOIN #ReportingMonths AS m ON m.snapshot_date = f.as_of_date
    WHERE f.mtd_salary IS NOT NULL
)
SELECT p.pl_name AS player_name, p.t_id AS team_id,
       a.as_of_date AS first_date, b.as_of_date AS latest_date,
       a.monthly_salary AS first_salary, b.monthly_salary AS latest_salary,
       b.monthly_salary - a.monthly_salary AS salary_increase
FROM SalaryHistory AS a
JOIN SalaryHistory AS b ON b.pl_id = a.pl_id AND b.last_row = 1
JOIN dbo.tblPlayerDim AS p ON p.pl_id = a.pl_id
WHERE a.first_row = 1 AND b.as_of_date > a.as_of_date
  AND b.monthly_salary > a.monthly_salary
ORDER BY salary_increase DESC, p.pl_name, p.pl_id;

-- 3. Alexsander Machado
-- How did average player salary by position change between the two latest
-- reporting months? Show the averages and player counts for both months.
WITH PositionAverages AS (
    SELECT p.p_id AS position_id,
           AVG(CASE WHEN m.reporting_month = @PreviousMonth
                    THEN CAST(f.mtd_salary AS decimal(19, 4)) END) AS previous_avg,
           AVG(CASE WHEN m.reporting_month = @LatestMonth
                    THEN CAST(f.mtd_salary AS decimal(19, 4)) END) AS latest_avg,
           COUNT(DISTINCT CASE WHEN m.reporting_month = @PreviousMonth
                               THEN f.pl_id END) AS previous_player_count,
           COUNT(DISTINCT CASE WHEN m.reporting_month = @LatestMonth
                               THEN f.pl_id END) AS latest_player_count
    FROM dbo.tblPlayerFact AS f
    JOIN dbo.tblPlayerDim AS p ON p.pl_id = f.pl_id
    JOIN #ReportingMonths AS m ON m.snapshot_date = f.as_of_date
    WHERE m.reporting_month IN (@PreviousMonth, @LatestMonth)
      AND f.mtd_salary IS NOT NULL
    GROUP BY p.p_id
)
SELECT position_id, @PreviousMonth AS previous_month, @LatestMonth AS latest_month,
       previous_avg, latest_avg, latest_avg - previous_avg AS average_change,
       previous_player_count, latest_player_count
FROM PositionAverages
ORDER BY position_id;

-- 4. Carlos Ruiz, Week 4.3 Collaboration Corner
-- How many players are on each team?
SELECT t.t_id AS team_id, t.t_code AS team_code,
       COUNT(DISTINCT p.pl_id) AS player_count
FROM dbo.tblTeamDim AS t
LEFT JOIN dbo.tblPlayerDim AS p ON p.t_id = t.t_id
GROUP BY t.t_id, t.t_code
ORDER BY player_count DESC, team_code, team_id;

DROP TABLE #ReportingMonths;
