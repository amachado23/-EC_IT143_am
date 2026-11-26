USE [EC_IT143_DA];
GO

CREATE OR ALTER VIEW dbo.v_w42_simpsons_am
AS
/*
Author: Alexsander Machado
Assignment: IT143 W4.2
Purpose: How many card transactions are in Planet Express?
*/
-- The fixed ID identifies the single answer row.
SELECT CONVERT(tinyint, 1) AS snapshot_id,
       COUNT_BIG(*) AS transaction_count
FROM [Simpsons].[dbo].[Planet_Express];
GO

SELECT snapshot_id, transaction_count
FROM dbo.v_w42_simpsons_am;
