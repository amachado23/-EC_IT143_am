/*
    EC_IT143_6.2_fwf_s3_am.sql
    Author: Alexsander Machado
    Step 3: Query the customer table
*/

USE [ EC_IT143_DA];
GO

SELECT CustomerID, ContactName,
       CASE WHEN SpacePosition = 0 THEN NULL
                ELSE RIGHT(CleanName, NULLIF(SpacePosition, 0) - 1)
           END AS AdHocLastName
FROM dbo.t_w3_schools_customers AS c
CROSS APPLY (VALUES (NULLIF(LTRIM(RTRIM(CONVERT(nvarchar(4000), c.ContactName))), N''))) AS n(CleanName)
CROSS APPLY (VALUES (CHARINDEX(N' ', REVERSE(CleanName)))) AS p(SpacePosition)
ORDER BY CustomerID;
