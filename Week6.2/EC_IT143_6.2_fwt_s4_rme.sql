/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s4_rme
PURPOSE: Step 4: Create after-update trigger dbo.trg_t_w3_schools_customers_last_modified_date.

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

DROP TRIGGER IF EXISTS dbo.trg_t_w3_schools_customers_last_modified_date;
GO

CREATE TRIGGER dbo.trg_t_w3_schools_customers_last_modified_date
    ON dbo.t_w3_schools_customers
    AFTER UPDATE
AS

/*****************************************************************************************************************
NAME:    dbo.trg_t_w3_schools_customers_last_modified_date
PURPOSE: Keep track of when a record was last modified

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/02/2026   RME           1. Built this script for EC IT143 W6.2


RUNTIME: 
1s

NOTES: 
Fires once per UPDATE statement. The "inserted" pseudo-table holds the rows that were changed,
so only those rows are stamped.
Research: https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql

******************************************************************************************************************/

BEGIN

    SET NOCOUNT ON;

    UPDATE t
       SET t.last_modified_date = GETDATE()
      FROM dbo.t_w3_schools_customers AS t
      JOIN inserted AS i
        ON i.CustomerID = t.CustomerID;

END;
GO
