USE [EC_IT143_DA];
GO

EXEC dbo.usp_w42_hello_world_am_refresh;

SELECT snapshot_id, current_date_time
FROM dbo.t_w42_hello_world_am;
