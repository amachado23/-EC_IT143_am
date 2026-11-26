USE [EC_IT143_DA];
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;
    TRUNCATE TABLE dbo.t_w42_myfc_am;

    -- Replace the previous answer with the current result from the view.
    INSERT INTO dbo.t_w42_myfc_am (snapshot_id, player_record_count)
    SELECT snapshot_id, player_record_count
    FROM dbo.v_w42_myfc_am;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    THROW;
END CATCH;

SELECT snapshot_id, player_record_count
FROM dbo.t_w42_myfc_am;
