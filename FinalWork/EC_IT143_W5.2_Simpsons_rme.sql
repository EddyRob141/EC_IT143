/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_Simpsons_rme
PURPOSE: Answer four questions about the Simpsons (Planet Express / FBS Viza Costmo) data set.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/28/2026   RME           1. Built this script for EC IT143 W5.2


RUNTIME: 
0m 2s

NOTES: 
Source data: Simpsons_Import.dbo.Planet_Express and Simpsons_Import.dbo.FBS_Viza_Costmo
Questions come from the "My Communities - Create Questions" worksheet.

>>> BEFORE RUNNING: verify the column names below against your tables. Run this check first:
    SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE
      FROM Simpsons_Import.INFORMATION_SCHEMA.COLUMNS
     ORDER BY TABLE_NAME, ORDINAL_POSITION;
    Names ASSUMED in this script (change if yours differ):
      Planet_Express  : Card_Member, Job_Title, Department, Category, Amount
      FBS_Viza_Costmo : Card_Member, Job_Title, Department, Transaction_Date, Description, Debit

>>> AUTHOR NOTE: all four questions below are authored by RME. The assignment requires at least one question
    per data set from another student. Replace one question and update its Author line (see Q4 slot).
******************************************************************************************************************/

USE EC_IT143_DA;
GO

-----------------------------------------------------------------------------------------------------------------
-- Q1: Which spending category uses the most money on the Planet Express card for each family member?
--     Marge needs the card member's name, job title, category, and total amount.
-- Author: RME (stakeholder: Marge Simpson, household budget manager)
-- A1: Amount is positive for some members and negative for others, so I use ABS() as a consistent sign rule.
--     Sub-answer 1: total the absolute Amount by member, job title, and category.
--     Sub-answer 2: rank categories within each member (highest total = 1) and keep rank 1.
-----------------------------------------------------------------------------------------------------------------

WITH category_totals AS
(
    SELECT Card_Member
         , Job_Title
         , Category
         , SUM(ABS(Amount)) AS total_amount
      FROM Simpsons_Import.dbo.Planet_Express
     GROUP BY Card_Member
            , Job_Title
            , Category
)
, ranked AS
(
    SELECT ct.*
         , ROW_NUMBER() OVER (PARTITION BY ct.Card_Member
                              ORDER BY ct.total_amount DESC) AS category_rank
      FROM category_totals AS ct
)
SELECT r.Card_Member
     , r.Job_Title
     , r.Category
     , r.total_amount
  FROM ranked AS r
 WHERE r.category_rank = 1
 ORDER BY r.total_amount DESC;
GO

-----------------------------------------------------------------------------------------------------------------
-- Q2: How many transactions did each family member make on the FBS Viza Costmo card in each year,
--     and what was their total debit?
-- Author: RME (stakeholder: card auditor reviewing the FBS Viza Costmo account)
-- A2: Group the card's transactions by member, department, and year of the transaction date,
--     then COUNT the rows and SUM the Debit column.
-----------------------------------------------------------------------------------------------------------------

SELECT f.Card_Member
     , f.Department
     , YEAR(f.Transaction_Date) AS transaction_year
     , COUNT(*)                 AS transaction_count
     , SUM(f.Debit)             AS total_debit
  FROM Simpsons_Import.dbo.FBS_Viza_Costmo AS f
 GROUP BY f.Card_Member
        , f.Department
        , YEAR(f.Transaction_Date)
 ORDER BY f.Card_Member
        , transaction_year;
GO

-----------------------------------------------------------------------------------------------------------------
-- Q3: Which department's members made the most purchases across both the FBS Viza Costmo and
--     Planet Express cards?
-- Author: RME (stakeholder: family financial planner)
-- A3: The two cards store money differently (Debit/Credit versus Amount), so I count transactions
--     instead of comparing dollars.
--     Sub-answer 1: count transactions per member and department on each card.
--     Sub-answer 2: combine the counts and total them per department.
-----------------------------------------------------------------------------------------------------------------

WITH card_counts AS
(
    SELECT Department, Card_Member, COUNT(*) AS fbs_count, 0 AS planet_count
      FROM Simpsons_Import.dbo.FBS_Viza_Costmo
     GROUP BY Department, Card_Member
    UNION ALL
    SELECT Department, Card_Member, 0, COUNT(*)
      FROM Simpsons_Import.dbo.Planet_Express
     GROUP BY Department, Card_Member
)
SELECT cc.Department
     , cc.Card_Member
     , SUM(cc.fbs_count)                    AS fbs_viza_costmo_transactions
     , SUM(cc.planet_count)                 AS planet_express_transactions
     , SUM(cc.fbs_count + cc.planet_count)  AS total_transactions
  FROM card_counts AS cc
 GROUP BY cc.Department
        , cc.Card_Member
 ORDER BY total_transactions DESC;
GO

-----------------------------------------------------------------------------------------------------------------
-- Q4: What was each family member's largest single transaction on the FBS Viza Costmo card,
--     and when did it happen?
-- Author: RME (stakeholder: family budget reviewer)
--     (Q4 SLOT: swap in a classmate-authored question here and credit that student by name.)
-- A4: Rank each member's transactions by Debit (largest first) and keep the top one per member.
-----------------------------------------------------------------------------------------------------------------

WITH ranked AS
(
    SELECT f.Card_Member
         , f.Job_Title
         , f.Transaction_Date
         , f.Description
         , f.Debit
         , ROW_NUMBER() OVER (PARTITION BY f.Card_Member
                              ORDER BY f.Debit DESC) AS debit_rank
      FROM Simpsons_Import.dbo.FBS_Viza_Costmo AS f
     WHERE f.Debit IS NOT NULL
)
SELECT r.Card_Member
     , r.Job_Title
     , r.Transaction_Date
     , r.Description
     , r.Debit
  FROM ranked AS r
 WHERE r.debit_rank = 1
 ORDER BY r.Debit DESC;
GO
