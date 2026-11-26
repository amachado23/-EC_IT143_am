USE [EC_IT143_DA];
GO

CREATE OR ALTER VIEW dbo.v_w42_myfc_am
AS
/*
Author: Alexsander Machado
Assignment: IT143 W4.2
Purpose: How many player records are in MyFC?
*/
-- The fixed ID identifies the single answer row.
SELECT CONVERT(tinyint, 1) AS snapshot_id,
       COUNT_BIG(*) AS player_record_count
FROM [MyFC].[dbo].[tblPlayerDim];
GO

SELECT snapshot_id, player_record_count
FROM dbo.v_w42_myfc_am;
