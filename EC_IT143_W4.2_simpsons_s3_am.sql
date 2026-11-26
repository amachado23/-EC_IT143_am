USE [EC_IT143_DA];
GO

SELECT CONVERT(tinyint, 1) AS snapshot_id,
       COUNT_BIG(*) AS transaction_count
FROM [Simpsons].[dbo].[Planet_Express];
