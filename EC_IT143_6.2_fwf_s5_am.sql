/*****************************************************************************************************************
NAME:    dbo.ufn_IT143_LastName
PURPOSE: Return the final word in a multiword customer contact name.

MODIFICATION LOG:
Ver      Date        Author              Description
-----    ----------  ------------------  ------------------------------------------------------------------------
1.0      12/06/2026  Alexsander Machado  Built this script for EC IT143 assignment 6.2.

RUNTIME:
Depends on the SQL Server environment.

NOTES:
Blank input returns NULL. The function uses spaces to delimit words.

******************************************************************************************************************/

USE [ EC_IT143_DA];
GO

-- https://learn.microsoft.com/en-us/sql/t-sql/statements/create-function-transact-sql
CREATE OR ALTER FUNCTION dbo.ufn_IT143_LastName (@ContactName nvarchar(4000))
RETURNS nvarchar(4000)
AS
BEGIN
    -- Strip outer spaces and treat an empty name as missing.
    DECLARE @CleanName nvarchar(4000) = NULLIF(LTRIM(RTRIM(@ContactName)), N'');
    DECLARE @SpacePosition int = CHARINDEX(N' ', REVERSE(@CleanName));

    -- A one-word name supplies a first name only.
    RETURN CASE WHEN @SpacePosition = 0 THEN NULL
                ELSE RIGHT(@CleanName, NULLIF(@SpacePosition, 0) - 1)
           END;
END;
GO
