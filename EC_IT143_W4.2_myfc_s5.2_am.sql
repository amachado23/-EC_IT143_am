USE [EC_IT143_DA];
GO

-- Rebuild only this assignment's snapshot table with an explicit schema.
SET XACT_ABORT ON;
BEGIN TRANSACTION;

DROP TABLE IF EXISTS dbo.t_w42_myfc_am;

CREATE TABLE dbo.t_w42_myfc_am
(
    snapshot_id tinyint NOT NULL PRIMARY KEY CHECK (snapshot_id = 1),
    player_record_count bigint NOT NULL CHECK (player_record_count >= 0)
);

COMMIT TRANSACTION;

SELECT snapshot_id, player_record_count
FROM dbo.t_w42_myfc_am;
