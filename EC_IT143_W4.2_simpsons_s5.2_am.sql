USE [EC_IT143_DA];
GO

-- Rebuild only this assignment's snapshot table with an explicit schema.
SET XACT_ABORT ON;
BEGIN TRANSACTION;

DROP TABLE IF EXISTS dbo.t_w42_simpsons_am;

CREATE TABLE dbo.t_w42_simpsons_am
(
    snapshot_id tinyint NOT NULL PRIMARY KEY CHECK (snapshot_id = 1),
    transaction_count bigint NOT NULL CHECK (transaction_count >= 0)
);

COMMIT TRANSACTION;

SELECT snapshot_id, transaction_count
FROM dbo.t_w42_simpsons_am;
