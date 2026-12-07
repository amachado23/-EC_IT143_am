/*
    EC_IT143_6.2_fwt_s3_am.sql
    Author: Alexsander Machado
    Step 3: Research and test a SQL Server built-in
*/

USE [ EC_IT143_DA];
GO

-- https://learn.microsoft.com/en-us/sql/relational-databases/triggers/use-the-inserted-and-deleted-tables
-- https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/sysutcdatetime-transact-sql
SELECT SYSUTCDATETIME() AS SampleLastModifiedDate;
