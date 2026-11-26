USE [EC_IT143_DA];
GO

-- Create the first version by copying the view's columns and current result.
IF OBJECT_ID(N'dbo.t_w42_hello_world_am', N'U') IS NULL
BEGIN
    SELECT snapshot_id, current_date_time
    INTO dbo.t_w42_hello_world_am
    FROM dbo.v_w42_hello_world_am;
END;

SELECT snapshot_id, current_date_time
FROM dbo.t_w42_hello_world_am;
