USE [EC_IT143_DA];
GO

SELECT CONVERT(tinyint, 1) AS snapshot_id,
       COUNT_BIG(*) AS player_record_count
FROM [MyFC].[dbo].[tblPlayerDim];
