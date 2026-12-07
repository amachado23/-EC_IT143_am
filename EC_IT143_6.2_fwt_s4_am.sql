/*****************************************************************************************************************
NAME:    dbo.trg_IT143_Customers_LastModifiedDate
PURPOSE: Record the UTC date and time of a customer update.

MODIFICATION LOG:
Ver      Date        Author              Description
-----    ----------  ------------------  ------------------------------------------------------------------------
1.0      12/06/2026  Alexsander Machado  Built this script for EC IT143 assignment 6.2.

RUNTIME:
Depends on the SQL Server environment.

NOTES:
The trigger stamps every row identified by CustomerID in inserted.

******************************************************************************************************************/

USE  [ EC_IT143_DA];
GO

IF COL_LENGTH(N'dbo.t_w3_schools_customers', N'LastModifiedDate') IS NULL
    ALTER TABLE dbo.t_w3_schools_customers ADD LastModifiedDate datetime2(7) NULL;
GO

CREATE OR ALTER TRIGGER dbo.trg_IT143_Customers_LastModifiedDate
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Ignore the audit updates issued by either assignment trigger.
    IF TRIGGER_NESTLEVEL(OBJECT_ID(N'dbo.trg_IT143_Customers_LastModifiedDate'), 'AFTER', 'DML') > 1
        OR (OBJECT_ID(N'dbo.trg_IT143_Customers_LastModifiedBy') IS NOT NULL
            AND TRIGGER_NESTLEVEL(OBJECT_ID(N'dbo.trg_IT143_Customers_LastModifiedBy'), 'AFTER', 'DML') > 0)
        RETURN;

    IF NOT EXISTS (SELECT 1 FROM inserted)
        RETURN;

    -- Capture one value for the entire statement and stamp each affected row.
    DECLARE @AuditValue datetime2(7) = SYSUTCDATETIME();
    UPDATE c
    SET LastModifiedDate = @AuditValue
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i ON i.CustomerID = c.CustomerID;
END;
GO
