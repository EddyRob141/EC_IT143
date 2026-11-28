/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_MyFC_rme
PURPOSE: Answer four questions about the MyFC (football club payroll) data set.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/28/2026   RME           1. Built this script for EC IT143 W5.2


RUNTIME: 
0m 2s

NOTES: 
Source data: MyFC.dbo.tblPlayerFact (one row per player per as_of_date, with mtd_salary),
plus the player and position tables.
Questions come from the "My Communities - Create Questions" worksheet.

>>> BEFORE RUNNING: verify the column names below against your tables. Run this check first:
    SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE
      FROM MyFC.INFORMATION_SCHEMA.COLUMNS
     ORDER BY TABLE_NAME, ORDINAL_POSITION;
    Names ASSUMED in this script (change if yours differ):
      tblPlayerFact : player_id, as_of_date (text), mtd_salary
      tblPlayer     : player_id, first_name, last_name, position_id
      tblPosition   : position_id, position_name

>>> AUTHOR NOTE: all four questions below are authored by RME. The assignment requires at least one question
    per data set from another student. Replace one question and update its Author line (see Q4 slot).
******************************************************************************************************************/

USE EC_IT143_DA;
GO

-----------------------------------------------------------------------------------------------------------------
-- Q1: Which five players have received the highest total month-to-date salary across all months on record?
-- Author: RME (stakeholder: team finance director)
-- A1: Total mtd_salary per player across all months, then keep the five largest totals.
-----------------------------------------------------------------------------------------------------------------

SELECT TOP (5)
       p.first_name
     , p.last_name
     , SUM(f.mtd_salary) AS total_salary
  FROM MyFC.dbo.tblPlayerFact AS f
  JOIN MyFC.dbo.tblPlayer     AS p
    ON p.player_id = f.player_id
 GROUP BY p.first_name
        , p.last_name
 ORDER BY total_salary DESC;
GO

-----------------------------------------------------------------------------------------------------------------
-- Q2: What was each player's salary in every month, and how did it change from month to month?
-- Author: RME (stakeholder: head coach)
-- A2: as_of_date is stored as text, so I convert it with TRY_CONVERT to sort months correctly.
--     LAG() pulls the previous month's salary for the same player so I can subtract it.
-----------------------------------------------------------------------------------------------------------------

WITH monthly AS
(
    SELECT p.first_name
         , p.last_name
         , TRY_CONVERT(date, f.as_of_date) AS as_of_date
         , f.mtd_salary
      FROM MyFC.dbo.tblPlayerFact AS f
      JOIN MyFC.dbo.tblPlayer     AS p
        ON p.player_id = f.player_id
     WHERE TRY_CONVERT(date, f.as_of_date) IS NOT NULL
)
SELECT m.first_name
     , m.last_name
     , m.as_of_date
     , m.mtd_salary
     , m.mtd_salary - LAG(m.mtd_salary) OVER (PARTITION BY m.first_name, m.last_name
                                              ORDER BY m.as_of_date) AS change_from_prior_month
  FROM monthly AS m
 ORDER BY m.last_name
        , m.first_name
        , m.as_of_date;
GO

-----------------------------------------------------------------------------------------------------------------
-- Q3: Which players have no salary records at all in the salary table?
-- Author: RME (stakeholder: team administrator)
-- A3: Keep players where no matching row exists in tblPlayerFact (NOT EXISTS anti-join).
-----------------------------------------------------------------------------------------------------------------

SELECT p.player_id
     , p.first_name
     , p.last_name
  FROM MyFC.dbo.tblPlayer AS p
 WHERE NOT EXISTS (SELECT 1
                     FROM MyFC.dbo.tblPlayerFact AS f
                    WHERE f.player_id = p.player_id)
 ORDER BY p.last_name
        , p.first_name;
GO

-----------------------------------------------------------------------------------------------------------------
-- Q4: How many players are assigned to each position, and what is the total salary for each position?
-- Author: RME (stakeholder: general manager)
--     (Q4 SLOT: swap in a classmate-authored question here and credit that student by name.)
-- A4: Requires position_id in tblPlayer (confirm with the schema check above).
--     COUNT(DISTINCT player_id) avoids counting a player once per month.
-----------------------------------------------------------------------------------------------------------------

SELECT pos.position_name
     , COUNT(DISTINCT p.player_id) AS player_count
     , SUM(f.mtd_salary)           AS total_mtd_salary
  FROM MyFC.dbo.tblPlayer      AS p
  JOIN MyFC.dbo.tblPosition    AS pos
    ON pos.position_id = p.position_id
  LEFT JOIN MyFC.dbo.tblPlayerFact AS f
    ON f.player_id = p.player_id
 GROUP BY pos.position_name
 ORDER BY total_mtd_salary DESC;
GO
