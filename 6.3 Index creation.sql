USE [AdventureWorks2022];

/*
Missing Index Details from SQLQuery14.sql - WIN-2PP2EAJ5C0M.AdventureWorks2022 (WIN-2PP2EAJ5C0M\Administrator (51))
The Query Processor estimates that implementing the following index could improve the query cost by 96.4982%.
*/


USE [AdventureWorks2022]
GO
CREATE NONCLUSTERED INDEX [IX_Firs_Last_Name]
ON [Person].[Person] ([FirstName])

GO

-- FIRST EXAMPLE - RUN INDEX AFTER  FIRST RUN AND RE - RUN IT
SELECT  FirstName, LastName
FROM Person.Person
WHERE FirstName = N'Aaron';




--


-- W6.3 | Query 2 | Missing index recommendation
-- SQL Server estimated a 97.9636% improvement in query cost.

CREATE NONCLUSTERED INDEX [IX_Address_City]
ON [Person].[Address] ([City]);


SELECT AddressID, City
FROM Person.Address
WHERE City = N'Bothell';


