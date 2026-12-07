/*
    EC_IT143_6.2_fwf_s7_am.sql
    Author: Alexsander Machado
    Step 7: Find mismatches (zero rows expected)
*/

USE [ EC_IT143_DA];
GO

;WITH Comparison AS
(
    SELECT CustomerID, ContactName,
           CASE WHEN SpacePosition = 0 THEN NULL
                ELSE RIGHT(CleanName, NULLIF(SpacePosition, 0) - 1)
           END AS ExpectedName,
           dbo.ufn_IT143_LastName(ContactName) AS FunctionName
    FROM dbo.t_w3_schools_customers AS c
CROSS APPLY (VALUES (NULLIF(LTRIM(RTRIM(CONVERT(nvarchar(4000), c.ContactName))), N''))) AS n(CleanName)
CROSS APPLY (VALUES (CHARINDEX(N' ', REVERSE(CleanName)))) AS p(SpacePosition)
)
SELECT CustomerID, ContactName, ExpectedName, FunctionName
FROM Comparison
WHERE EXISTS (SELECT ExpectedName EXCEPT SELECT FunctionName);

-- Check fixed expected values independently of the ad hoc expression.
SELECT tests.ContactName, tests.ExpectedName, actual.FunctionName
FROM (VALUES
    (N'  María  García López  ', N'López'),
    (N'Prince', NULL),
    (N'   ', NULL),
    (NULL, NULL)
) AS tests(ContactName, ExpectedName)
CROSS APPLY (VALUES (dbo.ufn_IT143_LastName(tests.ContactName))) AS actual(FunctionName)
WHERE EXISTS (SELECT tests.ExpectedName EXCEPT SELECT actual.FunctionName);
