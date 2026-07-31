-- =============================================================================
-- HR ATTRITION ANALYSIS - ADVANCED ANALYSIS
-- Project: HR-Attrition-Analysis
-- Manager / Executive / HR Dashboard queries + multi-dimensional analysis
-- =============================================================================

-- ---------------------------------------------------------------------------
-- A1. EXECUTIVE DASHBOARD - SINGLE ROW KPI CARD
-- ---------------------------------------------------------------------------
SELECT 
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    SUM(CASE WHEN Attrition = 'No' THEN 1 ELSE 0 END) AS active_employees,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'No' THEN 1 ELSE 0 END) / COUNT(*), 2) AS retention_rate_pct,
    ROUND(AVG(Age), 1) AS avg_age,
    ROUND(AVG(MonthlyIncome), 0) AS avg_monthly_income,
    ROUND(AVG(YearsAtCompany), 1) AS avg_years_at_company,
    ROUND(AVG(DistanceFromHome), 1) AS avg_distance_from_home,
    ROUND(100.0 * SUM(CASE WHEN OverTime = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS overtime_pct
FROM v_employee_clean;

-- ---------------------------------------------------------------------------
-- A2. DEPARTMENT PERFORMANCE MATRIX
-- ---------------------------------------------------------------------------
SELECT 
    Department,
    COUNT(*) AS headcount,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate,
    ROUND(AVG(MonthlyIncome), 0) AS avg_income,
    ROUND(AVG(YearsAtCompany), 1) AS avg_tenure,
    ROUND(AVG(JobSatisfaction), 2) AS avg_job_sat,
    ROUND(AVG(WorkLifeBalance), 2) AS avg_wlb,
    ROUND(100.0 * SUM(CASE WHEN OverTime = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS overtime_pct
FROM v_employee_clean
GROUP BY Department
ORDER BY attrition_rate DESC;

-- ---------------------------------------------------------------------------
-- A3. JOB ROLE RISK RANKING (with relative risk)
-- ---------------------------------------------------------------------------
WITH overall AS (
    SELECT ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS overall_rate
    FROM v_employee_clean
)
SELECT 
    e.JobRole,
    COUNT(*) AS headcount,
    ROUND(100.0 * SUM(CASE WHEN e.Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate,
    ROUND(
        (100.0 * SUM(CASE WHEN e.Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*)) 
        / NULLIF(o.overall_rate, 0), 2
    ) AS relative_risk
FROM v_employee_clean e
CROSS JOIN overall o
GROUP BY e.JobRole, o.overall_rate
ORDER BY attrition_rate DESC;

-- ---------------------------------------------------------------------------
-- A4. HEATMAP DATA - Department × AgeGroup Attrition Rate
-- ---------------------------------------------------------------------------
SELECT 
    Department,
    AgeGroup,
    COUNT(*) AS headcount,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY Department, AgeGroup
ORDER BY Department, 
    CASE AgeGroup
        WHEN 'Under 30' THEN 1 WHEN '30-39' THEN 2
        WHEN '40-49' THEN 3 ELSE 4
    END;

-- ---------------------------------------------------------------------------
-- A5. HEATMAP DATA - JobSatisfaction × OverTime
-- ---------------------------------------------------------------------------
SELECT 
    JobSatisfactionLabel,
    OverTime,
    COUNT(*) AS headcount,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY JobSatisfaction, JobSatisfactionLabel, OverTime
ORDER BY JobSatisfaction, OverTime;

-- ---------------------------------------------------------------------------
-- A6. SALARY VS ATTRITION BY JOB LEVEL
-- ---------------------------------------------------------------------------
SELECT 
    JobLevel,
    ROUND(AVG(CASE WHEN Attrition = 'Yes' THEN MonthlyIncome END), 0) AS avg_income_left,
    ROUND(AVG(CASE WHEN Attrition = 'No' THEN MonthlyIncome END), 0) AS avg_income_stayed,
    ROUND(
        AVG(CASE WHEN Attrition = 'No' THEN MonthlyIncome END) -
        AVG(CASE WHEN Attrition = 'Yes' THEN MonthlyIncome END)
    , 0) AS income_gap
FROM v_employee_clean
GROUP BY JobLevel
ORDER BY JobLevel;

-- ---------------------------------------------------------------------------
-- A7. COHORT STYLE - Tenure Band × Attrition with cumulative view
-- ---------------------------------------------------------------------------
SELECT 
    TenureBand,
    COUNT(*) AS headcount,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate,
    ROUND(AVG(MonthlyIncome), 0) AS avg_income,
    ROUND(AVG(JobSatisfaction), 2) AS avg_job_sat
FROM v_employee_clean
GROUP BY TenureBand
ORDER BY 
    CASE TenureBand
        WHEN '0-1 years' THEN 1 WHEN '2-5 years' THEN 2
        WHEN '6-10 years' THEN 3 ELSE 4
    END;

-- ---------------------------------------------------------------------------
-- A8. HIGH-RISK EMPLOYEE SEGMENT (for proactive retention)
-- Criteria: OverTime = Yes AND (JobSatisfaction <= 2 OR WorkLifeBalance <= 2)
--           AND YearsAtCompany BETWEEN 1 AND 5
-- ---------------------------------------------------------------------------
SELECT 
    EmployeeNumber,
    Department,
    JobRole,
    Age,
    Gender,
    MonthlyIncome,
    YearsAtCompany,
    JobSatisfactionLabel,
    WorkLifeBalanceLabel,
    OverTime,
    YearsSinceLastPromotion
FROM v_employee_clean
WHERE OverTime = 'Yes'
  AND (JobSatisfaction <= 2 OR WorkLifeBalance <= 2)
  AND YearsAtCompany BETWEEN 1 AND 5
  AND Attrition = 'No'   -- currently active – retention targets
ORDER BY MonthlyIncome ASC, JobSatisfaction ASC;

-- ---------------------------------------------------------------------------
-- A9. MANAGER DASHBOARD - Team stability indicators
-- ---------------------------------------------------------------------------
SELECT 
    CASE 
        WHEN YearsWithCurrManager <= 1 THEN 'New Manager Relationship'
        WHEN YearsWithCurrManager <= 3 THEN 'Developing'
        WHEN YearsWithCurrManager <= 6 THEN 'Established'
        ELSE 'Long-term'
    END AS manager_relationship,
    COUNT(*) AS employees,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate,
    ROUND(AVG(JobSatisfaction), 2) AS avg_job_sat,
    ROUND(AVG(YearsAtCompany), 1) AS avg_company_tenure
FROM v_employee_clean
GROUP BY 
    CASE 
        WHEN YearsWithCurrManager <= 1 THEN 'New Manager Relationship'
        WHEN YearsWithCurrManager <= 3 THEN 'Developing'
        WHEN YearsWithCurrManager <= 6 THEN 'Established'
        ELSE 'Long-term'
    END;

-- ---------------------------------------------------------------------------
-- A10. HR DASHBOARD - Education & Career path insights
-- ---------------------------------------------------------------------------
SELECT 
    EducationLabel,
    JobLevel,
    COUNT(*) AS headcount,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate,
    ROUND(AVG(MonthlyIncome), 0) AS avg_income,
    ROUND(AVG(YearsAtCompany), 1) AS avg_tenure
FROM v_employee_clean
GROUP BY Education, EducationLabel, JobLevel
ORDER BY Education, JobLevel;

-- ---------------------------------------------------------------------------
-- A11. COST OF ATTRITION PROXY (illustrative)
-- Assumes replacement cost ≈ 1.5 × annual salary for mid-level roles
-- ---------------------------------------------------------------------------
SELECT 
    Department,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(AVG(CASE WHEN Attrition = 'Yes' THEN MonthlyIncome * 12 END), 0) AS avg_annual_salary_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN MonthlyIncome * 12 * 1.5 ELSE 0 END)
    , 0) AS estimated_replacement_cost
FROM v_employee_clean
GROUP BY Department
ORDER BY estimated_replacement_cost DESC;

-- ---------------------------------------------------------------------------
-- A12. COMPARATIVE VIEW - All satisfaction dimensions
-- ---------------------------------------------------------------------------
SELECT 
    'Job Satisfaction' AS dimension,
    JobSatisfactionLabel AS level,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY JobSatisfaction, JobSatisfactionLabel
UNION ALL
SELECT 
    'Environment Satisfaction',
    EnvironmentSatisfactionLabel,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM v_employee_clean
GROUP BY EnvironmentSatisfaction, EnvironmentSatisfactionLabel
UNION ALL
SELECT 
    'Work-Life Balance',
    WorkLifeBalanceLabel,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM v_employee_clean
GROUP BY WorkLifeBalance, WorkLifeBalanceLabel
UNION ALL
SELECT 
    'Relationship Satisfaction',
    RelationshipSatisfactionLabel,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM v_employee_clean
GROUP BY RelationshipSatisfaction, RelationshipSatisfactionLabel
ORDER BY dimension, level;

-- End of advanced_analysis.sql
