/*
    EC_IT143_6.2_fwf_s4_am.sql
    Author: Alexsander Machado
    Step 4: Research and test the expression
*/

USE [ EC_IT143_DA];
GO

-- https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
-- https://learn.microsoft.com/en-us/sql/t-sql/functions/reverse-transact-sql
SELECT ContactName,
       CASE WHEN SpacePosition = 0 THEN NULL
                ELSE RIGHT(CleanName, NULLIF(SpacePosition, 0) - 1)
           END AS ExtractedName
FROM (VALUES
    (N'  María  García López  '),
    (N'Prince'),
    (N'   '),
    (CONVERT(nvarchar(4000), NULL))
) AS s(ContactName)
CROSS APPLY (VALUES (NULLIF(LTRIM(RTRIM(ContactName)), N''))) AS n(CleanName)
CROSS APPLY (VALUES (CHARINDEX(N' ', REVERSE(CleanName)))) AS p(SpacePosition);
