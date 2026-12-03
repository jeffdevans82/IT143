CREATE TRIGGER trg_hello_world_last_mod ON dbo.t_hello_world
AFTER UPDATE
AS

/*

NAME: dbo.trg_hello_world_last_mod
PURPOSE: Hello World - Last Modified by Trigger

MODIFICATION LOG:
Ver   Date		 Author		 Description
----- ---------- ----------- -------------------------------------------------------------------------------
1.0   12/02/2026 JEVANS		 1. Built this script for EC IT143

RUNTIME:
0m 1s
NOTES:
Keep track of the last modified date for each row in the table

*/

	UPDATE dbo.t_hello_world
		SET
			last_modified_date = GETDATE()
	 WHERE my_message IN
	 ( SELECT DISTINCT my_message
		FROM Inserted );
