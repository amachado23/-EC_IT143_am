USE [EC_IT143_DA];
GO

-- Rebuild only this assignment's snapshot table with an explicit schema.
SET XACT_ABORT ON;
BEGIN TRANSACTION;

DROP TABLE IF EXISTS dbo.t_w42_hello_world_am;

CREATE TABLE dbo.t_w42_hello_world_am
(
    snapshot_id tinyint NOT NULL PRIMARY KEY CHECK (snapshot_id = 1),
    current_date_time datetime NOT NULL
);

COMMIT TRANSACTION;

SELECT snapshot_id, current_date_time
FROM dbo.t_w42_hello_world_am;
