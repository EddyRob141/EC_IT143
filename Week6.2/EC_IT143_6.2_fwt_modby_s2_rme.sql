/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_modby_s2_rme
PURPOSE: Step 2: Begin creating an answer.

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

-- Q: How to keep track of who last modified a record (set "last modified by" to the server user)?

-- A: Well, here is your problem...
-- Customer record updated by login DESKTOP\jauss -> last_modified_by = DESKTOP\jauss
-- A default constraint only fires on INSERT, so an UPDATE will not change last_modified_by. An AFTER UPDATE trigger will.
-- Next step: add a column to hold the value, then research how to fill it automatically.
