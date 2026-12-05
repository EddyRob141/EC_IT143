/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s6_rme
PURPOSE: Step 6: Ask the next question.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/02/2026   RME           1. Built this script for EC IT143 W6.2


RUNTIME: 
0m 1s

NOTES: 
Table: dbo.t_w3_schools_customers. Column added: last_modified_date.
Research: https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql
 
******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Q: How to keep track of when a record was last modified?

-- A: Well, here is your problem...
-- Customer record updated on 12/02/2026 at 9:15 AM -> last_modified_date = 2026-12-02 09:15
-- A default constraint only fires on INSERT, so an UPDATE will not change last_modified_date. An AFTER UPDATE trigger will.
-- Next question: How do you track WHO last modified a record? (see the "modby" scripts)
