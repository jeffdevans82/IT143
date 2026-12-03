CREATE FUNCTION [dbo].[udf_parse_first_name]
(@v_combined_name AS VARCHAR (500))

RETURNS VARCHAR(100)

/*

NAME: dbo.udf_parse_first_name
PURPOSE: Parst first name from combined name

MODIFICATION LOG:
Ver		Date		Author		Description
-----   ----------  -----------
1.0     12/2/2026  JJEVANS		1. Built this script for EC IT143

RUNTIME:
0m 1s

NOTES:
Adapted from the following...
-- https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name
*/

		BEGIN
			DECLARE @v_first_name AS VARCHAR(100);
			SET @v_first_name = LEFT(@v_combined_name, CHARINDEX(' ', @v_combined_name + ' ') - 1);
			RETURN @v_first_name;
			DECLARE @v_last_name AS VARCHAR(100);
			SET @v_last_name = LEFT(@v_combined_name, CHARINDEX(' ', @v_combined_name + ' ') + 1);
			RETURN @v_last_name;


		END;
GO