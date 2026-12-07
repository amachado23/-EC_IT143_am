/*
    EC_IT143_6.2_fwf_s6_am.sql
    Author: Alexsander Machado
    Step 6: Compare ad hoc and function results
*/

USE [ EC_IT143_DA];
GO

SELECT CustomerID, ContactName,
       CASE WHEN SpacePosition = 0 THEN NULL
                ELSE RIGHT(CleanName, NULLIF(SpacePosition, 0) - 1)
           END AS ExpectedName,
       dbo.ufn_IT143_LastName(ContactName) AS FunctionName
FROM dbo.t_w3_schools_customers AS c
CROSS APPLY (VALUES (NULLIF(LTRIM(RTRIM(CONVERT(nvarchar(4000), c.ContactName))), N''))) AS n(CleanName)
CROSS APPLY (VALUES (CHARINDEX(N' ', REVERSE(CleanName)))) AS p(SpacePosition)
ORDER BY CustomerID;
