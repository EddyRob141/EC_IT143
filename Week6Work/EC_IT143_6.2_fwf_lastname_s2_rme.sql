/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_lastname_s2_rme
PURPOSE: Step 2: Begin creating an answer (journey so far and next step).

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

-- Q: How to extract last name from Contact Name?

-- A: Well, here is your problem...
-- ContactName = Alejandra Camino -> Camino
-- Next step: find a T-SQL expression that returns only the part I need, then wrap it in a scalar function.
