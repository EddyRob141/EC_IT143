/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_lastname_s8_rme
PURPOSE: Step 8: Ask the next question.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/02/2026   RME           1. Built this script for EC IT143 W6.2


RUNTIME: 
0m 1s

NOTES: 
Table: dbo.t_w3_schools_customers (materialized from dbo.v_w3_schools_customers).
Research: Google search "How to extract last name from combined name" -> https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name
 
******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Q: How to extract last name from Contact Name?

-- A: Well, here is your problem...
-- ContactName = Alejandra Camino -> Camino
-- Google search "How to extract last name from combined name tsql stack overflow"
-- https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name
-- Both functions are now built. Final result: first and last name side by side.

SELECT t.CustomerID
     , t.CustomerName
     , t.ContactName
     , dbo.udf_parse_first_name(t.ContactName) AS ContactName_first_name
     , dbo.udf_parse_last_name(t.ContactName)  AS ContactName_last_name
     , t.Address
     , t.City
     , t.Country
  FROM dbo.t_w3_schools_customers AS t
 ORDER BY 3;
