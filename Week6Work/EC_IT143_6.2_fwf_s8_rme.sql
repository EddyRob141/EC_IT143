/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s8_rme
PURPOSE: Step 8: Ask the next question.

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
-- Next question: How to extract last name from Contact Name?
-- Next step: build the same kind of function for the last name (see the "lastname" scripts).

SELECT t.CustomerID
     , t.CustomerName
     , t.ContactName
     , dbo.udf_parse_first_name(t.ContactName) AS ContactName_first_name
     , '' AS ContactName_last_name -- How to extract last name from Contact Name?
     , t.Address
     , t.City
     , t.Country
  FROM dbo.t_w3_schools_customers AS t
 ORDER BY 3;
