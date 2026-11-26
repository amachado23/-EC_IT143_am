USE [EC_IT143_DA];
GO

CREATE OR ALTER VIEW dbo.v_w42_hello_world_am
AS
/*
Author: Alexsander Machado
Assignment: IT143 W4.2
Purpose: What is the current date and time on the SQL Server?
*/
-- The fixed ID identifies the single answer row.
SELECT CONVERT(tinyint, 1) AS snapshot_id,
       GETDATE() AS current_date_time;
GO

SELECT snapshot_id, current_date_time
FROM dbo.v_w42_hello_world_am;
