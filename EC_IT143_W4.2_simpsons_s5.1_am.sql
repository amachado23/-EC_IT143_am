USE [EC_IT143_DA];
GO

-- Create the first version by copying the view's columns and current result.
IF OBJECT_ID(N'dbo.t_w42_simpsons_am', N'U') IS NULL
BEGIN
    SELECT snapshot_id, transaction_count
    INTO dbo.t_w42_simpsons_am
    FROM dbo.v_w42_simpsons_am;
END;

SELECT snapshot_id, transaction_count
FROM dbo.t_w42_simpsons_am;
