USE [EC_IT143_DA];
GO

CREATE OR ALTER PROCEDURE dbo.usp_w42_hello_world_am_refresh
AS
/*
Author: Alexsander Machado
Assignment: IT143 W4.2
Purpose: What is the current date and time on the SQL Server?
*/
BEGIN
    SET NOCOUNT ON;

    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;
        TRUNCATE TABLE dbo.t_w42_hello_world_am;

        -- Replace the previous answer with the current result from the view.
        INSERT INTO dbo.t_w42_hello_world_am (snapshot_id, current_date_time)
        SELECT snapshot_id, current_date_time
        FROM dbo.v_w42_hello_world_am;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO
