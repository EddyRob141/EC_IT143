/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_modby_s6_rme
PURPOSE: Step 6: Ask the next question.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/02/2026   RME           1. Built this script for EC IT143 W6.2


RUNTIME: 
0m 1s

NOTES: 
Table: dbo.t_w3_schools_customers. Column added: last_modified_by.
Research: https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql
 
******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Q: How to keep track of who last modified a record (set "last modified by" to the server user)?

-- A: Well, here is your problem...
-- Customer record updated by login DESKTOP\jauss -> last_modified_by = DESKTOP\jauss
-- A default constraint only fires on INSERT, so an UPDATE will not change last_modified_by. An AFTER UPDATE trigger will.
-- Both triggers are now built. Next question: can one trigger stamp both columns?
