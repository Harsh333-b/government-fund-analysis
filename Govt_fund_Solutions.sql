CREATE DATABASE Govt_fund;
USE Govt_fund;
SELECT * FROM govt_fund_utilization;

RENAME TABLE govt_fund_utilization
TO gv;

SELECT * FROM gv;
SELECT * FROM data_science;

-- A. Basic data cleaning
-- 1. How many total records and columns are present in the dataset?
SELECT COUNT(*) AS Total_Records FROM gv;
SELECT COUNT(*) AS Total_Columns FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'data_science'
AND TABLE_NAME = 'gv';

-- 2. Are there any duplicate Record_ID values? Identify and remove duplicate records if appropriate. 
SELECT record_id,COUNT(record_id) AS duplicate_count FROM gv
GROUP BY record_id
HAVING COUNT(record_id) > 1;

-- DELETE t1 FROM gv AS t1
-- JOIN gv AS t2
-- ON t1.record_id = t2.record_id;

SET SQL_SAFE_UPDATES = 1;

-- 3. How many NULL values are present in each column?
SELECT * FROM gv
WHERE record_id = 'GFU00832';

SELECT SUM(ISNULL(record_id)) AS record_id_nulls FROM gv;
SELECT SUM(ISNULL(Financial_Year)) AS Financial_Year_nulls FROM gv;
SELECT     
    SUM(ISNULL(state)) AS state_nulls,
    SUM(ISNULL(District)) AS District_nulls,
    SUM(ISNULL(Department)) AS Department_nulls,
    SUM(ISNULL(Scheme_Name)) AS spent_amt_nulls
FROM gv;
SELECT * FROM gv;
SELECT SUM(ISNULL(Fund_Utilized_Lakhs)) AS Fund_Utilized_nulls FROM gv;

SELECT 
    SUM(CASE WHEN Record_ID IS NULL OR TRIM(Record_ID) = '' THEN 1 ELSE 0 END) AS Record_ID_missing,
    SUM(CASE WHEN Financial_Year IS NULL OR TRIM(Financial_Year) = '' THEN 1 ELSE 0 END) AS Financial_Year_missing,
    SUM(CASE WHEN Date_of_Fund_Release IS NULL OR TRIM(Date_of_Fund_Release) = '' THEN 1 ELSE 0 END) AS Date_of_Fund_Release_missing,
    SUM(CASE WHEN State IS NULL OR TRIM(State) = '' THEN 1 ELSE 0 END) AS State_missing,
    SUM(CASE WHEN District IS NULL OR TRIM(District) = '' THEN 1 ELSE 0 END) AS District_missing,
    SUM(CASE WHEN Department IS NULL OR TRIM(Department) = '' THEN 1 ELSE 0 END) AS Department_missing,
    SUM(CASE WHEN Scheme_Name IS NULL OR TRIM(Scheme_Name) = '' THEN 1 ELSE 0 END) AS Scheme_Name_missing,
    SUM(CASE WHEN Scheme_Code IS NULL OR TRIM(Scheme_Code) = '' THEN 1 ELSE 0 END) AS Scheme_Code_missing,
    SUM(CASE WHEN Fund_Source IS NULL OR TRIM(Fund_Source) = '' THEN 1 ELSE 0 END) AS Fund_Source_missing,
    SUM(CASE WHEN Implementing_Agency IS NULL OR TRIM(Implementing_Agency) = '' THEN 1 ELSE 0 END) AS Implementing_Agency_missing,
    SUM(CASE WHEN Sanctioned_Amount_Lakhs IS NULL THEN 1 ELSE 0 END) AS Sanctioned_Amount_Lakhs_missing,
    SUM(CASE WHEN Fund_Released_Lakhs IS NULL THEN 1 ELSE 0 END) AS Fund_Released_Lakhs_missing,
    SUM(CASE WHEN Fund_Utilized_Lakhs IS NULL OR TRIM(Fund_Utilized_Lakhs) = '' THEN 1 ELSE 0 END) AS Fund_Utilized_Lakhs_missing,
    SUM(CASE WHEN Utilization_Percent IS NULL OR TRIM(Utilization_Percent) = '' THEN 1 ELSE 0 END) AS Utilization_Percent_missing,
    SUM(CASE WHEN Physical_Target_Units IS NULL THEN 1 ELSE 0 END) AS Physical_Target_Units_missing,
    SUM(CASE WHEN Physical_Achievement_Units IS NULL THEN 1 ELSE 0 END) AS Physical_Achievement_Units_missing,
    SUM(CASE WHEN Beneficiaries_Target IS NULL THEN 1 ELSE 0 END) AS Beneficiaries_Target_missing,
    SUM(CASE WHEN Beneficiaries_Covered IS NULL THEN 1 ELSE 0 END) AS Beneficiaries_Covered_missing,
    SUM(CASE WHEN Status IS NULL OR TRIM(Status) = '' THEN 1 ELSE 0 END) AS Status_missing,
    SUM(CASE WHEN Audit_Remarks IS NULL OR TRIM(Audit_Remarks) = '' THEN 1 ELSE 0 END) AS Audit_Remarks_missing,
    SUM(CASE WHEN Nodal_Officer_Contact IS NULL OR TRIM(Nodal_Officer_Contact) = '' THEN 1 ELSE 0 END) AS Nodal_Officer_Contact_missing
FROM gv;

SELECT COUNT(*) AS zero_count 
FROM gv
WHERE Beneficiaries_Covered = 0;


-- 4. Are there any blank or empty string values in Audit_Remarks, District, or other text columns?
DESCRIBE gv;	
SELECT 
    SUM(CASE WHEN Record_ID IS NULL OR TRIM(Record_ID) = '' THEN 1 ELSE 0 END) AS Record_ID_blanks,
    SUM(CASE WHEN Financial_Year IS NULL OR TRIM(Financial_Year) = '' THEN 1 ELSE 0 END) AS Financial_Year_blanks,
    SUM(CASE WHEN Date_of_Fund_Release IS NULL OR TRIM(Date_of_Fund_Release) = '' THEN 1 ELSE 0 END) AS Date_of_Fund_Release_blanks,
    SUM(CASE WHEN State IS NULL OR TRIM(State) = '' THEN 1 ELSE 0 END) AS State_blanks,
    SUM(CASE WHEN District IS NULL OR TRIM(District) = '' THEN 1 ELSE 0 END) AS District_blanks,
    SUM(CASE WHEN Department IS NULL OR TRIM(Department) = '' THEN 1 ELSE 0 END) AS Department_blanks,
    SUM(CASE WHEN Scheme_Name IS NULL OR TRIM(Scheme_Name) = '' THEN 1 ELSE 0 END) AS Scheme_Name_blanks,
    SUM(CASE WHEN Scheme_Code IS NULL OR TRIM(Scheme_Code) = '' THEN 1 ELSE 0 END) AS Scheme_Code_blanks,
    SUM(CASE WHEN Fund_Source IS NULL OR TRIM(Fund_Source) = '' THEN 1 ELSE 0 END) AS Fund_Source_blanks,
    SUM(CASE WHEN Implementing_Agency IS NULL OR TRIM(Implementing_Agency) = '' THEN 1 ELSE 0 END) AS Implementing_Agency_blanks,
    SUM(CASE WHEN Fund_Utilized_Lakhs IS NULL OR TRIM(Fund_Utilized_Lakhs) = '' THEN 1 ELSE 0 END) AS Fund_Utilized_Lakhs_blanks,
    SUM(CASE WHEN Utilization_Percent IS NULL OR TRIM(Utilization_Percent) = '' THEN 1 ELSE 0 END) AS Utilization_Percent_blanks,
    SUM(CASE WHEN Status IS NULL OR TRIM(Status) = '' THEN 1 ELSE 0 END) AS Status_blanks,
    SUM(CASE WHEN Audit_Remarks IS NULL OR TRIM(Audit_Remarks) = '' THEN 1 ELSE 0 END) AS Audit_Remarks_blanks,
    SUM(CASE WHEN Nodal_Officer_Contact IS NULL OR TRIM(Nodal_Officer_Contact) = '' THEN 1 ELSE 0 END) AS Nodal_Officer_Contact_blanks
FROM gv;

-- Convert empty text strings or spaces into true NULLs
-- UPDATE gv 
-- SET Physical_Target_Units = NULL 
-- WHERE TRIM(Physical_Target_Units) = '' 
--    OR Physical_Target_Units = 'NULL';
   
ALTER TABLE gv 
MODIFY COLUMN Physical_Target_Units INT;


-- Optional: If you prefer empty records to be 0 instead of NULL, run this:
-- UPDATE gv SET Physical_Target_Units = 0 WHERE Physical_Target_Units IS NULL;


-- 5. Are there unnecessary leading and trailing spaces in State, District, and Audit_Remarks?
SELECT
     SUM(CASE WHEN State != TRIM(State) THEN 1 ELSE 0 END) AS States_with_spaces,
     SUM(CASE WHEN District != TRIM(District) THEN 1 ELSE 0 END) AS District_with_spaces,
     SUM(CASE WHEN Audit_Remarks != TRIM(Audit_Remarks) THEN 1 ELSE 0 END) AS audit_remarks_with_spaces
FROM gv;

SELECT Record_ID, State, District, Audit_Remarks 
FROM gv
WHERE State != TRIM(State)
   OR District != TRIM(District)
   OR Audit_Remarks != TRIM(Audit_Remarks);
   
-- UPDATE gv 
-- SET 
--     State = TRIM(State),
--     District = TRIM(District),
--     Audit_Remarks = TRIM(Audit_Remarks);

-- B. Missing value treatment
-- 6. How will you handle missing values in Fund_Utilized_Lakhs? Should you replace them with zero, an average, or calculate them using other columns?
-- Convert empty strings, text 'NULL', or spaces into official database NULL values
SET SQL_SAFE_UPDATES = 0;
UPDATE gv 
SET Fund_Utilized_Lakhs = NULL 
WHERE TRIM(Fund_Utilized_Lakhs) = '' 
   OR Fund_Utilized_Lakhs = 'NULL';

ALTER TABLE gv 
MODIFY COLUMN Fund_Utilized_Lakhs DOUBLE;

UPDATE gv
set Fund_Utilized_Lakhs = Fund_Utilized_Lakhs * (CAST(REPLACE(Utilization_Percent, '%' , '') AS DOUBLE) / 100) 
WHERE Fund_Utilized_Lakhs IS NULL 
AND Fund_Released_Lakhs IS NOT NULL
AND Utilization_Percent IS NOT NULL;

-- UPDATE gv 
-- SET Fund_Utilized_Lakhs = 0 
-- WHERE Fund_Utilized_Lakhs IS NULL 
--   AND Fund_Released_Lakhs = 0;


-- 7. How will you handle missing values in Physical_Achievement_Units?
SELECT Physical_Achievement_Units FROM gv;
SELECT Record_ID, Physical_Target_Units, Fund_Released_Lakhs, Physical_Achievement_Units
FROM gv
WHERE Physical_Achievement_Units = 0;


-- 8. How will you handle missing values in Beneficiaries_Covered?
SELECT Record_ID, Fund_Released_Lakhs, Physical_Achievement_Units, Beneficiaries_Target, Beneficiaries_Covered
FROM gv
WHERE Beneficiaries_Covered = 0;

UPDATE gv
SET Beneficiaries_Covered = ROUND(Beneficiaries_Target * (Physical_Achievement_Units / Physical_Target_Units), 0)
WHERE Beneficiaries_Covered = 0
  AND Physical_Target_Units > 0 
  AND Physical_Achievement_Units IS NOT NULL;


-- 9. How will you handle missing Audit_Remarks? Can you replace NULL with 'No remarks recorded'?
SELECT Audit_Remarks FROM gv;
UPDATE gv
SET Audit_Remarks = 'No remarks recorded' 
WHERE Audit_Remarks IS NULL 
OR TRIM(Audit_Remarks) = '';

-- 10. Are there missing values in Remaining Release Fund? Can you recalculate them using Fund_Released_Lakhs minus Fund_Utilized_Lakhs?
SELECT * FROM gv;
ALTER TABLE gv
ADD COLUMN Remaining_Release_Fund DOUBLE;

UPDATE gv
SET Remaining_Release_Fund = Fund_Released_Lakhs - Fund_Utilized_Lakhs 
WHERE Fund_Released_Lakhs IS NOT NULL 
AND Fund_Utilized_Lakhs IS NOT NULL;

select * from GV;

-- C. Data consistency and validation
-- 11. Is the Date_of_Fund_Release column stored in a proper DATE format? Convert it into the correct MySQL date format.
DESCRIBE gv;
UPDATE gv
SET Date_of_Fund_Release = NULL
WHERE TRIM(Date_of_Fund_Release) = ''
OR Date_of_Fund_Release = 'NULL';

UPDATE gv
SET Date_of_Fund_Release = str_to_date(Date_of_Fund_Release, '%Y-%m-%d')
WHERE Date_of_Fund_Release IS NOT NULL;

ALTER TABLE gv
MODIFY COLUMN Date_of_Fund_Release DATE;

DESCRIBE GV;

-- 12. Are State and District names consistently formatted? For example, indore, Indore, and Indore should be standardized.
SELECT * FROM gv;

-- 13. Is Fund_Utilized_Lakhs always less than or equal to Fund_Released_Lakhs? Identify invalid records.
SELECT Fund_Utilized_LakhS FROM GV
WHERE Fund_Utilized_Lakhs >= Fund_Released_Lakhs;

SELECT COUNT(*) AS total_invalid_financial_records
FROM gv
WHERE Fund_Utilized_Lakhs < Fund_Released_Lakhs;

-- 14. Does Physical_Achievement_Units exceed Physical_Target_Units? Does Beneficiaries_Covered exceed Beneficiaries_Target? Identify and investigate these records.
SELECT Record_ID, Scheme_Name, District,Physical_Target_Units, Physical_Achievement_Units,Beneficiaries_Target, Beneficiaries_Covered
FROM gv
WHERE (Physical_Achievement_Units > Physical_Target_Units)
OR (Beneficiaries_Covered > Beneficiaries_Target);

-- 15. Are Percentage Utilized fund and Physical achievement percentage calculated correctly? Verify both using their original numerical columns.
SELECT Record_id, CAST(REPLACE(Utilization_Percent, '%', '') AS DOUBLE) AS Stored_Utilization_pct,
ROUND((Fund_Utilized_Lakhs / Fund_Released_Lakhs) * 100 , 2) AS calculated_utilization_pct,
ROUND((Physical_Achievement_Units / Physical_Target_Units) * 100, 2) AS calculated_Achievement_pct
FROM GV
WHERE Fund_Released_Lakhs > 0 AND Physical_Target_Units > 0;


-- A. Government fund allocation analysis
-- 1. What is the total sanctioned amount, total released amount, and total utilized amount across all government schemes?
SELECT scheme_Name, ROUND(SUM(Sanctioned_Amount_Lakhs),2) AS total_sanctioned_amount, ROUND(SUM(Fund_Released_Lakhs),2) AS Total_released_amount,
SUM(Fund_Utilized_Lakhs) AS total_utilized_amount
FROM gv
GROUP BY scheme_Name;

-- 2. Which states have received the highest total government fund allocation?
SELECT State, ROUND(SUM(fund_released_lakhs),2) as Government_fund_allocation
FROM gv
GROUP BY STATE
ORDER BY Government_fund_allocation desc
LIMIT 5;

-- 3. Which five districts have received the highest total fund releases?
SELECT District, ROUND(SUM(fund_released_lakhs),2) as Total_fund_releases
FROM gv
GROUP BY District
ORDER BY  Total_fund_releases desc
LIMIT 5;

-- 4. Which government departments have received the highest overall sanctioned funds?
SELECT department , ROUND(SUM(Sanctioned_Amount_Lakhs),2) AS Overall_sanctioned_funds
FROM gv
GROUP BY department
ORDER BY Overall_sanctioned_funds DESC
LIMIT 5;

-- 5. Which government schemes have received the highest total fund allocation?
SELECT scheme_name , ROUND(SUM(Fund_Released_Lakhs),2) AS Total_fund_allocation
FROM GV
GROUP BY scheme_name
order by Total_fund_allocation DESC
LIMIT 5;

-- 6. What percentage of the sanctioned amount has actually been released for each scheme?
SELECT Scheme_Name,ROUND(SUM(Sanctioned_Amount_Lakhs), 2) AS Total_Sanctioned_Lakhs,
ROUND(SUM(Fund_Released_Lakhs), 2) AS Total_Released_Lakhs,
ROUND((SUM(Fund_Released_Lakhs) / SUM(Sanctioned_Amount_Lakhs)) * 100, 2) AS Percent_Amount_Released
FROM gv
GROUP BY Scheme_Name
HAVING SUM(Sanctioned_Amount_Lakhs) > 0
ORDER BY Percent_Amount_Released DESC;


-- B. Fund utilization analysis
-- 7. Which states have the highest fund utilization percentage?
SELECT State,ROUND(SUM(Fund_Utilized_Lakhs), 2) AS Total_Utilized_Lakhs,ROUND(SUM(Fund_Released_Lakhs), 2) AS Total_Released_Lakhs,
ROUND((SUM(Fund_Utilized_Lakhs) / SUM(Fund_Released_Lakhs)) * 100, 2) AS Overall_Fund_Utilization_Percentage
FROM gv
GROUP BY State
HAVING SUM(Fund_Released_Lakhs) > 0
ORDER BY Overall_Fund_Utilization_Percentage DESC
LIMIT 5;

-- 8. Which five schemes have the lowest fund utilization percentage?
SELECT Scheme_Name,ROUND(SUM(Fund_Utilized_Lakhs), 2) AS Total_Utilized_Lakhs,ROUND(SUM(Fund_Released_Lakhs), 2) AS Total_Released_Lakhs,
ROUND((SUM(Fund_Utilized_Lakhs) / SUM(Fund_Released_Lakhs)) * 100, 2) AS Actual_Utilization_Percentage
FROM gv
GROUP BY Scheme_Name
HAVING SUM(Fund_Released_Lakhs) > 0
ORDER BY Actual_Utilization_Percentage ASC
LIMIT 5;


-- 9. How much released government money remains unutilized in total?
SELECT ROUND(SUM(Remaining_Release_Fund), 2) AS Total_Unutilized_Fund_Lakhs
FROM gv;

-- 10. Which districts have the highest amount of unutilized funds?
SELECT District ,State, ROUND(SUM(Fund_Released_Lakhs) - SUM(Fund_Utilized_Lakhs),2) as Total_unutilized_funds_amount
FROM gv
GROUP BY District,state
ORDER BY Total_unutilized_funds_amount DESC
limit 5;

-- 11. Which implementing agencies have the highest average fund utilization percentage?
SELECT Implementing_Agency, ROUND(AVG(Utilization_Percent),2) Average_fund_utilization_percentage FROM gv
GROUP BY Implementing_Agency;

SELECT 
    Implementing_Agency,
    ROUND(SUM(Fund_Utilized_Lakhs), 2) AS Total_Utilized_Lakhs,
    ROUND(SUM(Fund_Released_Lakhs), 2) AS Total_Released_Lakhs,
    ROUND((SUM(Fund_Utilized_Lakhs) / SUM(Fund_Released_Lakhs)) * 100, 2) AS True_Average_Utilization_Percentage
FROM gv
GROUP BY Implementing_Agency
HAVING SUM(Fund_Released_Lakhs) > 0
ORDER BY True_Average_Utilization_Percentage DESC
LIMIT 5;


-- 12. Which government schemes have utilized more than 80% of their released funds?
SELECT scheme_name, ROUND(SUM(Fund_Utilized_Lakhs),2) AS Total_Utilized_Lakhs,
ROUND(SUM(Fund_Released_Lakhs),2) AS Total_Released_Lakhs,
ROUND((SUM(Fund_Utilized_Lakhs) / SUM(Fund_Released_Lakhs)) * 100, 2) Utilization_Percentage
FROM gv
GROUP BY Scheme_name
HAVING SUM(Fund_Released_Lakhs) > 0
AND (SUM(Fund_Utilized_Lakhs) / SUM(Fund_Released_Lakhs)) * 100 > 65.00
ORDER BY Utilization_Percentage DESC;


-- C. Project performance and status analysis
-- 13. How many projects are Completed, Ongoing, Delayed, and Not Started?
SELECT Status,COUNT(Status) AS Projects_Counts FROM gv
GROUP BY status
order by Projects_Counts DESC;

-- 14. Which states have the highest number of delayed projects?
SELECT state,Status,COUNT(Status) AS Delayed_Projects_Counts FROM gv
WHERE status = 'Delayed'
GROUP BY status,state
order by Delayed_Projects_Counts DESC
LIMIT 5;

-- 15. Which departments have the highest number of completed projects?
SELECT Department, COUNT(Status) as Completed_project_count from gv
WHERE Status = 'completed'
GROUP BY Department,status
ORDER BY Completed_project_count desc;

-- 16. What is the average physical achievement percentage for each government scheme?
SELECT Scheme_Name,SUM(Physical_Target_Units) AS Total_Target_Units,ROUND(SUM(Physical_Achievement_Units), 2) AS Total_Achievement_Units,
ROUND((SUM(Physical_Achievement_Units) / SUM(Physical_Target_Units)) * 100, 2) AS Average_Physical_Achievement_Percentage
FROM gv
GROUP BY Scheme_Name
HAVING SUM(Physical_Target_Units) > 0
ORDER BY Average_Physical_Achievement_Percentage DESC;

-- 17. Which districts have the lowest physical achievement percentage?
SELECT district,SUM(Physical_Target_Units) AS Total_Target_Units,ROUND(SUM(Physical_Achievement_Units), 2) AS Total_Achievement_Units,
ROUND((SUM(Physical_Achievement_Units) / SUM(Physical_Target_Units)) * 100, 2) AS Average_Physical_Achievement_Percentage
FROM gv
GROUP BY district
HAVING SUM(Physical_Target_Units) > 0
ORDER BY Average_Physical_Achievement_Percentage asc
limit 10;

-- 18. Which projects have utilized more than 80% of their funds but achieved less than 50% of their physical targets?
SELECT Record_ID,Scheme_Name,District,Fund_Released_Lakhs,Fund_Utilized_Lakhs,
ROUND((Fund_Utilized_Lakhs / Fund_Released_Lakhs) * 100, 2) AS Fund_Utilization_Percentage,Physical_Target_Units,Physical_Achievement_Units,
ROUND((Physical_Achievement_Units / Physical_Target_Units) * 100, 2) AS Physical_Achievement_Percentage
FROM gv
WHERE Fund_Released_Lakhs > 0 
AND Physical_Target_Units > 0
AND (Fund_Utilized_Lakhs / Fund_Released_Lakhs) * 100 > 80.00
AND (Physical_Achievement_Units / Physical_Target_Units) * 100 < 50.00
ORDER BY Fund_Utilization_Percentage DESC;

-- 19. Which projects have received funds but have not started any physical work?
SELECT record_id , scheme_name, district, Fund_Released_Lakhs,Fund_Utilized_Lakhs, Physical_Target_Units,Physical_Achievement_Units,status
FROM gv
WHERE Fund_Released_Lakhs > 0 
AND (Physical_Achievement_Units = 0 or Physical_Achievement_Units IS NOT NULL)
ORDER BY Fund_released_lakhs DESC;

-- 20. Is there any relationship between fund utilization percentage and physical achievement percentage?
SELECT 
    CASE 
        WHEN (Fund_Utilized_Lakhs / Fund_Released_Lakhs) * 100 >= 75 THEN 'High Fund Utilization (>=75%)'
        WHEN (Fund_Utilized_Lakhs / Fund_Released_Lakhs) * 100 BETWEEN 30 AND 74.99 THEN 'Medium Fund Utilization (30-75%)'
        ELSE 'Low Fund Utilization (<30%)'
    END AS Fund_Utilization_Group,
    ROUND(AVG((Physical_Achievement_Units / Physical_Target_Units) * 100), 2) AS Avg_Physical_Achievement_Percentage,
    COUNT(*) AS Project_Count
FROM gv
WHERE Fund_Released_Lakhs > 0 
AND Physical_Target_Units > 0
GROUP BY 1
ORDER BY 2 DESC;


-- D. Beneficiary analysis
-- 21. What is the total number of targeted beneficiaries and actual beneficiaries covered?
SELECT SUM(Beneficiaries_Target) AS Total_Targeted_Beneficiaries, 
ROUND(SUM(Beneficiaries_Covered), 0) AS Total_Beneficiaries_Covered,
ROUND((SUM(Beneficiaries_Covered) / SUM(Beneficiaries_Target)) * 100, 2) AS Overall_Coverage_Percentage
FROM gv;


-- 22. Which states have covered the highest number of beneficiaries?
SELECT State , SUM(Beneficiaries_Covered) AS number_of_beneficiaries FROM GV
group by state
ORDER BY number_of_beneficiaries DESC
limit 5;

-- 23. Which government schemes have the highest beneficiary coverage percentage?
SELECT Scheme_Name , ROUND((SUM(Beneficiaries_Covered) / SUM(Beneficiaries_Target)) * 100, 2) AS Overall_Coverage_Percentage 
FROM GV
group by Scheme_Name
ORDER BY Overall_Coverage_Percentage DESC
limit 5;

-- 24. Which districts have the largest gap between targeted beneficiaries and covered beneficiaries?
SELECT District, State,SUM(Beneficiaries_Target) AS Total_Targeted,
ROUND(SUM(Beneficiaries_Covered), 0) AS Total_Covered,
ROUND(SUM(Beneficiaries_Target) - SUM(Beneficiaries_Covered), 0) AS Beneficiary_Gap
FROM gv
GROUP BY District, State
ORDER BY Beneficiary_Gap DESC
LIMIT 5;

-- 25. Which schemes have achieved more than 90% of their beneficiary targets?
SELECT Scheme_Name , sum(beneficiaries_target) AS Total_Target,
ROUND(SUM(Beneficiaries_Covered),0) as Total_Covered,
ROUND((SUM(Beneficiaries_Covered) / SUM(Beneficiaries_Target)) * 100 , 2) AS Beneficiary_Achievement_Percentage
FROM GV
group by Scheme_Name
HAVING SUM(Beneficiaries_Target) > 0 
AND (SUM(Beneficiaries_Covered) / SUM(Beneficiaries_Target)) * 100 > 60.00
ORDER BY Beneficiary_Achievement_Percentage DESC;

-- E. Advanced business analysis
-- 26. Which government departments have the highest average fund utilization percentage, and how do they compare?
SELECT Department,COUNT(*) AS Total_Projects,ROUND(SUM(Fund_Released_Lakhs), 2) AS Total_Released_Lakhs,
ROUND(SUM(Fund_Utilized_Lakhs), 2) AS Total_Utilized_Lakhs,
ROUND((SUM(Fund_Utilized_Lakhs) / SUM(Fund_Released_Lakhs)) * 100, 2) AS Weighted_Utilization_Percentage,
ROUND(AVG(CAST(REPLACE(Utilization_Percent, '%', '') AS DOUBLE)), 2) AS Simple_Row_Avg_Percentage
FROM gv
WHERE Fund_Released_Lakhs > 0
GROUP BY Department
ORDER BY Weighted_Utilization_Percentage DESC;

-- 27. Which schemes have the highest average unutilized funds per project?
SELECT Scheme_name, COUNT(*) AS Total_Project, ROUND(SUM(Fund_Released_Lakhs),2) AS total_released_lakhs,
ROUND(SUM(Fund_released_lakhS - Fund_Utilized_Lakhs), 2) as Total_Unutilized_Lakhs,
ROUND(AVG(Fund_Released_Lakhs - Fund_Utilized_Lakhs), 2) AS Avg_Unutilized_Per_Project_Lakhs
FROM gv
WHERE Fund_Released_Lakhs is not null
AND Fund_Utilized_Lakhs is not null
GROUP BY scheme_name
ORDER BY Avg_Unutilized_Per_Project_Lakhs DESC
LIMIT 5;

-- 28. What are the top three performing districts in each state based on physical achievement percentage?
WITH CTE AS (
SELECT state, district, SUM(Physical_Target_Units) as Total_Target_Units,SUM(Physical_Achievement_Units) AS Total_Achievement_Units,
ROUND((SUM(Physical_Achievement_Units) / SUM(Physical_Target_Units)) * 100,2) AS physical_achievement_percentage,
ROW_NUMBER() OVER(
   PARTITION BY state
   ORDER BY (SUM(Physical_Achievement_Units) / SUM(Physical_Target_Units)) DESC
) AS State_Rank
FROM gv
group by State, district
HAVING SUM(Physical_Target_Units) > 0 
)
SELECT state, state_rank, district, Total_Target_Units, Total_Achievement_Units, physical_achievement_percentage
FROM CTE
WHERE state_rank <= 3
ORDER BY state ASC , State_rank ASC;

-- 29. Which implementing agencies have the highest number of delayed projects?
SELECT Implementing_Agency , COUNT(status) as Delayed_Project_count
FROM gv
WHERE status = "delayed"
GROUP BY Implementing_Agency
order by Delayed_Project_count desc;

-- 30. Which projects should be prioritized for government monitoring based on low fund utilization, low physical achievement, and high unutilized funds?
SELECT Record_ID,Scheme_Name,State,District,Implementing_Agency,ROUND(Fund_Released_Lakhs, 2) AS Released_Lakhs,
ROUND(Fund_Utilized_Lakhs, 2) AS Utilized_Lakhs,ROUND(Fund_Released_Lakhs - Fund_Utilized_Lakhs, 2) AS Unutilized_Funds_Lakhs,
ROUND((Fund_Utilized_Lakhs / Fund_Released_Lakhs) * 100, 2) AS Fund_Utilization_Pct,
ROUND((Physical_Achievement_Units / Physical_Target_Units) * 100, 2) AS Physical_Achievement_Pct,TRIM(Status) AS Status
FROM gv
WHERE Fund_Released_Lakhs > 0 
AND Physical_Target_Units > 0
AND (Fund_Utilized_Lakhs / Fund_Released_Lakhs) * 100 < 50
AND (Physical_Achievement_Units / Physical_Target_Units) * 100 < 50
AND (Fund_Released_Lakhs - Fund_Utilized_Lakhs) >= 100
ORDER BY Unutilized_Funds_Lakhs DESC
LIMIT 20;


-- Advanced SQL Analysis
-- Find the top 5 states by fund utilization
SELECT state, ROUND(SUM(Fund_Utilized_Lakhs),2) AS Fund_Utilized_Lakhs FROM gv
GROUP BY State
ORDER BY Fund_Utilized_Lakhs desc
LIMIT 5;


-- Rank districts within each state 
WITH DistrictSummary AS (
    SELECT TRIM(State) AS state,TRIM(District) AS district,SUM(COALESCE(Fund_Utilized_Lakhs, 0)) AS total_utilized_lakhs
    FROM gv
    GROUP BY TRIM(State), TRIM(District)
)
SELECT state,district,total_utilized_lakhs,
RANK() OVER (
	PARTITION BY state 
	ORDER BY total_utilized_lakhs DESC
) AS state_ranking
FROM DistrictSummary
ORDER BY state, state_ranking;


-- Rank schemes by utilization percentage
SELECT Scheme_Name,Scheme_Code,
ROUND(
	(SUM(COALESCE(Fund_Utilized_Lakhs, 0)) / NULLIF(SUM(Fund_Released_Lakhs), 0)) * 100, 2) AS overall_utilization_pct,
RANK() OVER (
	ORDER BY (SUM(COALESCE(Fund_Utilized_Lakhs, 0)) / NULLIF(SUM(Fund_Released_Lakhs), 0)) DESC
) AS scheme_ranking
FROM gv
GROUP BY Scheme_Name, Scheme_Code
ORDER BY scheme_ranking;

-- Categorize utilization into High, Medium and Low
SELECT Record_ID,Fund_Utilized_Lakhs,
CASE
	WHEN Fund_Utilized_Lakhs IS NULL THEN 'Not Reported'
	WHEN Fund_Utilized_Lakhs >= 450 THEN 'High'
	WHEN Fund_Utilized_Lakhs >= 250 THEN 'Medium'
	ELSE 'Low'
END AS Categories
FROM gv;

-- Find schemes performing above average
WITH SchemePerformance AS (
SELECT Scheme_Name,Scheme_Code,
	ROUND(
		(SUM(COALESCE(Fund_Utilized_Lakhs, 0)) / NULLIF(SUM(Fund_Released_Lakhs), 0)) * 100, 2) AS utilization_pct
    FROM gv
    GROUP BY Scheme_Name, Scheme_Code
)
SELECT Scheme_Name,Scheme_Code,utilization_pct,
ROUND((SELECT AVG(utilization_pct) FROM SchemePerformance), 2) AS overall_avg_pct
FROM SchemePerformance
WHERE utilization_pct > (SELECT AVG(utilization_pct) FROM SchemePerformance)
ORDER BY utilization_pct DESC;

-- Analyse department and scheme performance using separate tables
SELECT TRIM(Department) AS department,COUNT(*) AS total_projects,
ROUND(SUM(COALESCE(Sanctioned_Amount_Lakhs, 0)), 2) AS total_sanctioned_lakhs,
ROUND(SUM(COALESCE(Fund_Released_Lakhs, 0)), 2) AS total_released_lakhs,
ROUND(SUM(COALESCE(Fund_Utilized_Lakhs, 0)), 2) AS total_utilized_lakhs,
ROUND((SUM(COALESCE(Fund_Utilized_Lakhs, 0)) / NULLIF(SUM(Fund_Released_Lakhs), 0)) * 100, 2) AS utilization_pct,
ROUND((SUM(COALESCE(Physical_Achievement_Units, 0)) / NULLIF(SUM(Physical_Target_Units), 0)) * 100, 2) AS physical_achievement_pct
FROM gv
GROUP BY TRIM(Department)
ORDER BY utilization_pct DESC;

-- Analyse fund releases year-wise and month-wise
SELECT TRIM(Financial_Year) AS financial_year,COUNT(*) AS release_count,
ROUND(SUM(COALESCE(Fund_Released_Lakhs, 0)), 2) AS total_released_lakhs,
ROUND(SUM(COALESCE(Fund_Utilized_Lakhs, 0)), 2) AS total_utilized_lakhs
FROM gv
GROUP BY TRIM(Financial_Year)
ORDER BY financial_year;

-- Compare Completed, Delayed and Ongoing records by department
WITH ParsedDates AS (
SELECT STR_TO_DATE(TRIM(Date_of_Fund_Release), '%m/%d/%Y') AS release_date,COALESCE(Fund_Released_Lakhs, 0) AS released_lakhs
FROM gv
WHERE Date_of_Fund_Release IS NOT NULL AND TRIM(Date_of_Fund_Release) != ''
)
SELECT YEAR(release_date) AS calendar_year,MONTH(release_date) AS month_num,MONTHNAME(release_date) AS month_name,
COUNT(*) AS release_count,ROUND(SUM(released_lakhs), 2) AS total_released_lakhs
FROM ParsedDates
GROUP BY YEAR(release_date), MONTH(release_date), MONTHNAME(release_date)
ORDER BY calendar_year, month_num;

