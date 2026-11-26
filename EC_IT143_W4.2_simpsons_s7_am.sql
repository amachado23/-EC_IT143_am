USE [EC_IT143_DA];
GO

CREATE OR ALTER PROCEDURE dbo.usp_w42_simpsons_am_refresh
AS
/*
Author: Alexsander Machado
Assignment: IT143 W4.2
Purpose: How many card transactions are in Planet Express?
*/
BEGIN
    SET NOCOUNT ON;

    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;
        TRUNCATE TABLE dbo.t_w42_simpsons_am;

        -- Replace the previous answer with the current result from the view.
        INSERT INTO dbo.t_w42_simpsons_am (snapshot_id, transaction_count)
        SELECT snapshot_id, transaction_count
        FROM dbo.v_w42_simpsons_am;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO
