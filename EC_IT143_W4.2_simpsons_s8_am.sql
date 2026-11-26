USE [EC_IT143_DA];
GO

EXEC dbo.usp_w42_simpsons_am_refresh;

SELECT snapshot_id, transaction_count
FROM dbo.t_w42_simpsons_am;
