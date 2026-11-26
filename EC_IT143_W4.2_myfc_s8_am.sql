USE [EC_IT143_DA];
GO

EXEC dbo.usp_w42_myfc_am_refresh;

SELECT snapshot_id, player_record_count
FROM dbo.t_w42_myfc_am;
