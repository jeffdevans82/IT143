-- Q2: How to keep track of when a record was last modified?
-- A2: Maybe use an after update trigger?

-- Q3: Did it work?
-- A3: Well, lets see... yup

-- Remove stuff it it is already there
DELETE FROM dbo.t_hello_world
	WHERE my_message IN('Hello World1', 'Hello World3', 'Hello World4');

-- Load test rows
INSERT INTO dbo.t_hello_world(my_message)
VALUES('Hello Word2'), ('Hello World3');

-- See if trigger worked
SELECT t.*
	FROM dbo.t_hello_world AS t;

-- Try it again
UPDATE dbo.t_hello_world SET my_message = 'Hello World4'
	WHERE my_message = 'Hello World3';

--See if trigger worked
SELECT t.*
	FROM dbo.t_hello_world AS t;