/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_modby_s3_rme
PURPOSE: Step 3: Research and test a solution (add the column, test the expression).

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
-- Research: https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql

IF COL_LENGTH('dbo.t_w3_schools_customers', 'last_modified_by') IS NULL
    ALTER TABLE dbo.t_w3_schools_customers
        ADD last_modified_by VARCHAR(128) NOT NULL CONSTRAINT DF_t_w3_customers_last_mod_by DEFAULT (SUSER_NAME());
GO

SELECT t.CustomerID
     , t.ContactName
     , t.last_modified_by
  FROM dbo.t_w3_schools_customers AS t
 ORDER BY t.CustomerID;
