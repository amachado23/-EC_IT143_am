/*
    EC_IT143_6.2_fwt_s5_am.sql
    Author: Alexsander Machado
    Step 5: Test two rows and roll back
*/

USE [ EC_IT143_DA];
GO

SET XACT_ABORT ON;

IF @@TRANCOUNT <> 0
    THROW 50002, 'Use an SSMS window without an open transaction for this demo.', 1;

BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @DemoCustomers TABLE (CustomerID int PRIMARY KEY);
    INSERT INTO @DemoCustomers (CustomerID)
    SELECT TOP (2) CustomerID
    FROM dbo.t_w3_schools_customers WITH (UPDLOCK, HOLDLOCK)
    ORDER BY CustomerID;

    IF (SELECT COUNT(*) FROM @DemoCustomers) <> 2
        THROW 50003, 'The demo needs at least two customer rows.', 1;

    SELECT N'Before' AS Stage, c.CustomerID, c.City, c.LastModifiedDate
    FROM dbo.t_w3_schools_customers AS c
    JOIN @DemoCustomers AS d ON d.CustomerID = c.CustomerID
    ORDER BY c.CustomerID;

    DECLARE @StartedUtc datetime2(7) = SYSUTCDATETIME();
    UPDATE c
    SET City = CASE WHEN c.City = N'Demo A' THEN N'Demo B' ELSE N'Demo A' END
    FROM dbo.t_w3_schools_customers AS c
    JOIN @DemoCustomers AS d ON d.CustomerID = c.CustomerID;

    DECLARE @FinishedUtc datetime2(7) = SYSUTCDATETIME();

    SELECT N'After' AS Stage, c.CustomerID, c.City, c.LastModifiedDate,
           CASE WHEN LastModifiedDate IS NOT NULL AND LastModifiedDate >= @StartedUtc AND LastModifiedDate <= @FinishedUtc THEN N'PASS' ELSE N'FAIL' END AS TestResult
    FROM dbo.t_w3_schools_customers AS c
    JOIN @DemoCustomers AS d ON d.CustomerID = c.CustomerID
    ORDER BY c.CustomerID;

    IF (SELECT COUNT(*) FROM dbo.t_w3_schools_customers AS c
        JOIN @DemoCustomers AS d ON d.CustomerID = c.CustomerID
        WHERE LastModifiedDate IS NOT NULL AND LastModifiedDate >= @StartedUtc AND LastModifiedDate <= @FinishedUtc) <> 2
        THROW 50004, 'Expected the trigger to stamp both updated rows.', 1;

    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;
