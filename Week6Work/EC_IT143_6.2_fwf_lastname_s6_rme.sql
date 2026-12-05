/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_lastname_s6_rme
PURPOSE: Step 6: Compare UDF results to ad hoc query results side by side.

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

SELECT t.ContactName
     , CASE WHEN CHARINDEX(' ', t.ContactName) = 0 THEN ''
                  ELSE RIGHT(t.ContactName, CHARINDEX(' ', REVERSE(t.ContactName)) - 1)
             END AS last_name
     , dbo.udf_parse_last_name(t.ContactName) AS last_name2
  FROM dbo.t_w3_schools_customers AS t
 ORDER BY 1;
