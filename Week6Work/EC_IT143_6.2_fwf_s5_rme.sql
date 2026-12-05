/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s5_rme
PURPOSE: Step 5: Create user-defined scalar function dbo.udf_parse_first_name.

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

DROP FUNCTION IF EXISTS dbo.udf_parse_first_name;
GO

CREATE FUNCTION dbo.udf_parse_first_name
(
    @v_combined_name AS VARCHAR(500)
)
RETURNS VARCHAR(100)

/*****************************************************************************************************************
NAME:    dbo.udf_parse_first_name
PURPOSE: Parse First Name from combined name

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/02/2026   RME           1. Built this script for EC IT143 W6.2


RUNTIME: 
1s

NOTES: 
Adapted from the following...
https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name

******************************************************************************************************************/

BEGIN

    DECLARE @v_result AS VARCHAR(100);

    SET @v_result = LEFT(LTRIM(@v_combined_name), CHARINDEX(' ', LTRIM(@v_combined_name) + ' ') - 1);

    RETURN @v_result;

END;
GO
