-- =============================================================================
-- HR ATTRITION ANALYSIS - DATA CLEANING & VALIDATION
-- Project: HR-Attrition-Analysis
-- =============================================================================

-- ---------------------------------------------------------------------------
-- 1. CHECK FOR NULL VALUES
-- ---------------------------------------------------------------------------
SELECT 
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS null_age,
    SUM(CASE WHEN Attrition IS NULL THEN 1 ELSE 0 END) AS null_attrition,
    SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS null_department,
    SUM(CASE WHEN MonthlyIncome IS NULL THEN 1 ELSE 0 END) AS null_income,
    SUM(CASE WHEN JobRole IS NULL THEN 1 ELSE 0 END) AS null_jobrole,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS null_gender,
    SUM(CASE WHEN OverTime IS NULL THEN 1 ELSE 0 END) AS null_overtime
FROM employees;
-- Expected: all zeros (original dataset has no missing values)

-- ---------------------------------------------------------------------------
-- 2. DUPLICATE CHECK (by EmployeeNumber)
-- ---------------------------------------------------------------------------
SELECT EmployeeNumber, COUNT(*) AS cnt
FROM employees
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;
-- Expected: empty result set

-- ---------------------------------------------------------------------------
-- 3. CONSTANT / LOW-VARIANCE COLUMNS
-- ---------------------------------------------------------------------------
SELECT 
    COUNT(DISTINCT EmployeeCount) AS distinct_employee_count,
    COUNT(DISTINCT Over18) AS distinct_over18,
    COUNT(DISTINCT StandardHours) AS distinct_standard_hours
FROM employees;
-- These columns have single values and can be ignored in analysis

-- ---------------------------------------------------------------------------
-- 4. CREATE CLEAN VIEW (recommended for all downstream queries)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE VIEW v_employee_clean AS
SELECT
    EmployeeNumber,
    Attrition,
    Age,
    Gender,
    MaritalStatus,
    Education,
    CASE Education
        WHEN 1 THEN 'Below College'
        WHEN 2 THEN 'College'
        WHEN 3 THEN 'Bachelor'
        WHEN 4 THEN 'Master'
        WHEN 5 THEN 'Doctor'
    END AS EducationLabel,
    EducationField,
    DistanceFromHome,
    Department,
    JobRole,
    JobLevel,
    BusinessTravel,
    OverTime,
    NumCompaniesWorked,
    TotalWorkingYears,
    YearsAtCompany,
    YearsInCurrentRole,
    YearsSinceLastPromotion,
    YearsWithCurrManager,
    TrainingTimesLastYear,
    DailyRate,
    HourlyRate,
    MonthlyIncome,
    MonthlyRate,
    PercentSalaryHike,
    StockOptionLevel,
    EnvironmentSatisfaction,
    CASE EnvironmentSatisfaction
        WHEN 1 THEN 'Low' WHEN 2 THEN 'Medium'
        WHEN 3 THEN 'High' WHEN 4 THEN 'Very High'
    END AS EnvironmentSatisfactionLabel,
    JobSatisfaction,
    CASE JobSatisfaction
        WHEN 1 THEN 'Low' WHEN 2 THEN 'Medium'
        WHEN 3 THEN 'High' WHEN 4 THEN 'Very High'
    END AS JobSatisfactionLabel,
    RelationshipSatisfaction,
    CASE RelationshipSatisfaction
        WHEN 1 THEN 'Low' WHEN 2 THEN 'Medium'
        WHEN 3 THEN 'High' WHEN 4 THEN 'Very High'
    END AS RelationshipSatisfactionLabel,
    WorkLifeBalance,
    CASE WorkLifeBalance
        WHEN 1 THEN 'Bad' WHEN 2 THEN 'Good'
        WHEN 3 THEN 'Better' WHEN 4 THEN 'Best'
    END AS WorkLifeBalanceLabel,
    JobInvolvement,
    CASE JobInvolvement
        WHEN 1 THEN 'Low' WHEN 2 THEN 'Medium'
        WHEN 3 THEN 'High' WHEN 4 THEN 'Very High'
    END AS JobInvolvementLabel,
    PerformanceRating,
    CASE PerformanceRating
        WHEN 1 THEN 'Low' WHEN 2 THEN 'Good'
        WHEN 3 THEN 'Excellent' WHEN 4 THEN 'Outstanding'
    END AS PerformanceRatingLabel,
    -- Derived age groups for analysis
    CASE 
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50+'
    END AS AgeGroup,
    -- Income bands
    CASE 
        WHEN MonthlyIncome < 3000 THEN 'Low (<3k)'
        WHEN MonthlyIncome BETWEEN 3000 AND 5999 THEN 'Medium (3k-6k)'
        WHEN MonthlyIncome BETWEEN 6000 AND 9999 THEN 'High (6k-10k)'
        ELSE 'Very High (10k+)'
    END AS IncomeBand,
    -- Tenure bands
    CASE 
        WHEN YearsAtCompany < 2 THEN '0-1 years'
        WHEN YearsAtCompany BETWEEN 2 AND 5 THEN '2-5 years'
        WHEN YearsAtCompany BETWEEN 6 AND 10 THEN '6-10 years'
        ELSE '10+ years'
    END AS TenureBand
FROM employees;

-- ---------------------------------------------------------------------------
-- 5. DATA VALIDATION SUMMARY
-- ---------------------------------------------------------------------------
SELECT 
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct,
    MIN(Age) AS min_age,
    MAX(Age) AS max_age,
    ROUND(AVG(Age), 1) AS avg_age,
    MIN(MonthlyIncome) AS min_income,
    MAX(MonthlyIncome) AS max_income,
    ROUND(AVG(MonthlyIncome), 0) AS avg_income
FROM v_employee_clean;

-- End of data_cleaning.sql
