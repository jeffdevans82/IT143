DROP INDEX IX_my_index ON [Person].[Address]

SELECT pa.*
	FROM  Person.Address AS pa
 WHERE pa.PostalCode = '98019';

USE [AdventureWorks2022]
GO
CREATE NONCLUSTERED INDEX IX_my_index
ON [Person].[Address] ([City])

GO

