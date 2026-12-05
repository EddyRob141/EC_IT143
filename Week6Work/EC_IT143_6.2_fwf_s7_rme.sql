/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s7_rme
PURPOSE: Step 7: "0 results expected" test using a Common Table Expression.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/02/2026   RME           1. Built this script for EC IT143 W6.2


RUNTIME: 
0m 1s

NOTES: 
Table: dbo.t_w3_schools_customers (materialized from dbo.v_w3_schools_customers).
Research: Google search "How to extract first name from combined name" -> https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name
 
******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Q: How to extract first name from Contact Name?

-- A: Well, here is your problem...
-- ContactName = Alejandra Camino -> Alejandra
-- Google search "How to extract first name from combined name tsql stack overflow"
-- https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name

WITH s1 -- Use a Common Table Expression and compare first_name to first_name2
AS (SELECT t.ContactName
         , LEFT(t.ContactName, CHARINDEX(' ', t.ContactName + ' ') - 1) AS first_name
         , dbo.udf_parse_first_name(t.ContactName) AS first_name2
      FROM dbo.t_w3_schools_customers AS t)
SELECT s1.*
  FROM s1
 WHERE s1.first_name <> s1.first_name2; -- Expected result is 0 rows
