/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s5_rme
PURPOSE: Step 5: Test results to see if they are as expected.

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

-- 1) Before
SELECT t.CustomerID, t.ContactName, t.City, t.last_modified_date
  FROM dbo.t_w3_schools_customers AS t
 WHERE t.CustomerID = 69;

-- 2) Update one row (no real data change, just fire the trigger)
UPDATE dbo.t_w3_schools_customers
   SET City = City
 WHERE CustomerID = 69;

-- 3) After: last_modified_date should be new for CustomerID 69 only
SELECT t.CustomerID, t.ContactName, t.City, t.last_modified_date
  FROM dbo.t_w3_schools_customers AS t
 WHERE t.CustomerID IN (69, 52);
