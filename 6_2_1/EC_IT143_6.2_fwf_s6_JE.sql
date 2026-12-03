-- Q: How to extract first name from Contact Name?

-- A: Well, here is your problem...
-- CustomerName = Alejandra Camino -> Alejandra
-- Google search "How to extract first name and combined name tsql stack overflow"
-- https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name

SELECT t.ContactName
	, LEFT(t.ContactName, CHARINDEX(' ', t.ContactName + ' ') - 1) AS first_name
	, dbo.udf_parse_first_name(t.ContactName) AS first_name2
  FROM dbo.t_w3_schools_customers AS t
 ORDER by 1;

 SELECT t.ContactName
	, RIGHT(t.ContactName, CHARINDEX(' ', t.ContactName + ' ') + 1) AS last_name
	, dbo.udf_parse_last_name(t.ContactName) AS last_name2
  FROM dbo.t_w3_schools_customers AS t
 ORDER by 1;