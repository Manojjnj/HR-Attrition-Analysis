-- =============================================================================
-- HR ATTRITION ANALYSIS - EXPLORATORY DATA ANALYSIS (EDA)
-- Project: HR-Attrition-Analysis
-- =============================================================================

-- ---------------------------------------------------------------------------
-- 1. OVERALL ATTRITION SNAPSHOT
-- ---------------------------------------------------------------------------
SELECT 
    Attrition,
    COUNT(*) AS employee_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM v_employee_clean
GROUP BY Attrition;

-- ---------------------------------------------------------------------------
-- 2. BASIC DESCRIPTIVE STATISTICS
-- ---------------------------------------------------------------------------
SELECT 
    ROUND(AVG(Age), 1) AS avg_age,
    ROUND(AVG(MonthlyIncome), 0) AS avg_monthly_income,
    ROUND(AVG(YearsAtCompany), 1) AS avg_years_at_company,
    ROUND(AVG(DistanceFromHome), 1) AS avg_distance_from_home,
    ROUND(AVG(TotalWorkingYears), 1) AS avg_total_working_years,
    ROUND(AVG(NumCompaniesWorked), 1) AS avg_companies_worked,
    ROUND(AVG(PercentSalaryHike), 1) AS avg_salary_hike_pct
FROM v_employee_clean;

-- ---------------------------------------------------------------------------
-- 3. DISTRIBUTION BY DEPARTMENT
-- ---------------------------------------------------------------------------
SELECT 
    Department,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM v_employee_clean
GROUP BY Department
ORDER BY attrition_rate_pct DESC;

-- ---------------------------------------------------------------------------
-- 4. DISTRIBUTION BY JOB ROLE
-- ---------------------------------------------------------------------------
SELECT 
    JobRole,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM v_employee_clean
GROUP BY JobRole
ORDER BY attrition_rate_pct DESC;

-- ---------------------------------------------------------------------------
-- 5. GENDER DISTRIBUTION & ATTRITION
-- ---------------------------------------------------------------------------
SELECT 
    Gender,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM v_employee_clean
GROUP BY Gender;

-- ---------------------------------------------------------------------------
-- 6. MARITAL STATUS
-- ---------------------------------------------------------------------------
SELECT 
    MaritalStatus,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM v_employee_clean
GROUP BY MaritalStatus
ORDER BY attrition_rate_pct DESC;

-- ---------------------------------------------------------------------------
-- 7. EDUCATION LEVEL
-- ---------------------------------------------------------------------------
SELECT 
    EducationLabel,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM v_employee_clean
GROUP BY Education, EducationLabel
ORDER BY Education;

-- ---------------------------------------------------------------------------
-- 8. AGE GROUP ANALYSIS
-- ---------------------------------------------------------------------------
SELECT 
    AgeGroup,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct,
    ROUND(AVG(MonthlyIncome), 0) AS avg_income
FROM v_employee_clean
GROUP BY AgeGroup
ORDER BY 
    CASE AgeGroup
        WHEN 'Under 30' THEN 1
        WHEN '30-39' THEN 2
        WHEN '40-49' THEN 3
        ELSE 4
    END;

-- ---------------------------------------------------------------------------
-- 9. OVERTIME IMPACT
-- ---------------------------------------------------------------------------
SELECT 
    OverTime,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM v_employee_clean
GROUP BY OverTime;

-- ---------------------------------------------------------------------------
-- 10. WORK-LIFE BALANCE
-- ---------------------------------------------------------------------------
SELECT 
    WorkLifeBalanceLabel,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM v_employee_clean
GROUP BY WorkLifeBalance, WorkLifeBalanceLabel
ORDER BY WorkLifeBalance;

-- ---------------------------------------------------------------------------
-- 11. JOB SATISFACTION
-- ---------------------------------------------------------------------------
SELECT 
    JobSatisfactionLabel,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM v_employee_clean
GROUP BY JobSatisfaction, JobSatisfactionLabel
ORDER BY JobSatisfaction;

-- ---------------------------------------------------------------------------
-- 12. BUSINESS TRAVEL
-- ---------------------------------------------------------------------------
SELECT 
    BusinessTravel,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_company,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM v_employee_clean
GROUP BY BusinessTravel
ORDER BY attrition_rate_pct DESC;

-- End of exploratory_analysis.sql
