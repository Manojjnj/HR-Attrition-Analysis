-- =============================================================================
-- HR ATTRITION ANALYSIS - BUSINESS QUESTIONS (40+ Queries)
-- Project: HR-Attrition-Analysis
-- Each query answers a specific business question relevant to HR leadership
-- =============================================================================

-- Q01: What is the overall attrition rate?
SELECT 
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS overall_attrition_rate_pct
FROM v_employee_clean;

-- Q02: Which department has the highest attrition?
SELECT Department, 
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY Department
ORDER BY attrition_rate DESC
LIMIT 1;

-- Q03: Which department has the lowest attrition?
SELECT Department, 
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY Department
ORDER BY attrition_rate ASC
LIMIT 1;

-- Q04: Which job role has the highest attrition rate?
SELECT JobRole,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY JobRole
ORDER BY attrition_rate DESC
LIMIT 5;

-- Q05: Is attrition higher among employees who work overtime?
SELECT OverTime,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY OverTime;

-- Q06: How does attrition vary by age group?
SELECT AgeGroup,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY AgeGroup
ORDER BY AgeGroup;

-- Q07: Do single employees leave more often than married ones?
SELECT MaritalStatus,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY MaritalStatus
ORDER BY attrition_rate DESC;

-- Q08: Is there a gender difference in attrition?
SELECT Gender,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY Gender;

-- Q09: How does education level relate to attrition?
SELECT EducationLabel,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY Education, EducationLabel
ORDER BY Education;

-- Q10: What is the average monthly income of employees who left vs stayed?
SELECT Attrition,
       ROUND(AVG(MonthlyIncome), 0) AS avg_monthly_income,
       ROUND(MIN(MonthlyIncome), 0) AS min_income,
       ROUND(MAX(MonthlyIncome), 0) AS max_income
FROM v_employee_clean
GROUP BY Attrition;

-- Q11: Does lower income correlate with higher attrition? (Income bands)
SELECT IncomeBand,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY IncomeBand
ORDER BY 
    CASE IncomeBand
        WHEN 'Low (<3k)' THEN 1
        WHEN 'Medium (3k-6k)' THEN 2
        WHEN 'High (6k-10k)' THEN 3
        ELSE 4
    END;

-- Q12: How does distance from home affect attrition?
SELECT 
    CASE 
        WHEN DistanceFromHome <= 5 THEN '0-5 km'
        WHEN DistanceFromHome <= 10 THEN '6-10 km'
        WHEN DistanceFromHome <= 20 THEN '11-20 km'
        ELSE '21+ km'
    END AS distance_band,
    COUNT(*) AS headcount,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY 
    CASE 
        WHEN DistanceFromHome <= 5 THEN '0-5 km'
        WHEN DistanceFromHome <= 10 THEN '6-10 km'
        WHEN DistanceFromHome <= 20 THEN '11-20 km'
        ELSE '21+ km'
    END
ORDER BY distance_band;

-- Q13: What is the impact of years at company on attrition?
SELECT TenureBand,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY TenureBand
ORDER BY 
    CASE TenureBand
        WHEN '0-1 years' THEN 1
        WHEN '2-5 years' THEN 2
        WHEN '6-10 years' THEN 3
        ELSE 4
    END;

-- Q14: Do employees with longer time since last promotion leave more?
SELECT 
    CASE 
        WHEN YearsSinceLastPromotion = 0 THEN 'Promoted this year'
        WHEN YearsSinceLastPromotion BETWEEN 1 AND 2 THEN '1-2 years ago'
        WHEN YearsSinceLastPromotion BETWEEN 3 AND 5 THEN '3-5 years ago'
        ELSE '6+ years ago'
    END AS promotion_lag,
    COUNT(*) AS headcount,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY 
    CASE 
        WHEN YearsSinceLastPromotion = 0 THEN 'Promoted this year'
        WHEN YearsSinceLastPromotion BETWEEN 1 AND 2 THEN '1-2 years ago'
        WHEN YearsSinceLastPromotion BETWEEN 3 AND 5 THEN '3-5 years ago'
        ELSE '6+ years ago'
    END;

-- Q15: How does job satisfaction relate to attrition?
SELECT JobSatisfactionLabel,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY JobSatisfaction, JobSatisfactionLabel
ORDER BY JobSatisfaction;

-- Q16: How does environment satisfaction relate to attrition?
SELECT EnvironmentSatisfactionLabel,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY EnvironmentSatisfaction, EnvironmentSatisfactionLabel
ORDER BY EnvironmentSatisfaction;

-- Q17: How does work-life balance relate to attrition?
SELECT WorkLifeBalanceLabel,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY WorkLifeBalance, WorkLifeBalanceLabel
ORDER BY WorkLifeBalance;

-- Q18: Impact of stock option level on attrition
SELECT StockOptionLevel,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY StockOptionLevel
ORDER BY StockOptionLevel;

-- Q19: Performance rating vs attrition
SELECT PerformanceRatingLabel,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY PerformanceRating, PerformanceRatingLabel
ORDER BY PerformanceRating;

-- Q20: Business travel frequency vs attrition
SELECT BusinessTravel,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY BusinessTravel
ORDER BY attrition_rate DESC;

-- Q21: Top 5 highest attrition job roles with average income
SELECT JobRole,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate,
       ROUND(AVG(MonthlyIncome), 0) AS avg_income
FROM v_employee_clean
GROUP BY JobRole
ORDER BY attrition_rate DESC
LIMIT 5;

-- Q22: Attrition by department and gender
SELECT Department, Gender,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY Department, Gender
ORDER BY Department, Gender;

-- Q23: Average years with current manager for attrited vs retained
SELECT Attrition,
       ROUND(AVG(YearsWithCurrManager), 1) AS avg_years_with_manager
FROM v_employee_clean
GROUP BY Attrition;

-- Q24: Number of companies worked previously vs attrition
SELECT 
    CASE 
        WHEN NumCompaniesWorked = 0 THEN '0 (First job)'
        WHEN NumCompaniesWorked BETWEEN 1 AND 2 THEN '1-2'
        WHEN NumCompaniesWorked BETWEEN 3 AND 4 THEN '3-4'
        ELSE '5+'
    END AS companies_worked,
    COUNT(*) AS headcount,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY 
    CASE 
        WHEN NumCompaniesWorked = 0 THEN '0 (First job)'
        WHEN NumCompaniesWorked BETWEEN 1 AND 2 THEN '1-2'
        WHEN NumCompaniesWorked BETWEEN 3 AND 4 THEN '3-4'
        ELSE '5+'
    END;

-- Q25: Training times last year vs attrition
SELECT TrainingTimesLastYear,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY TrainingTimesLastYear
ORDER BY TrainingTimesLastYear;

-- Q26: Job involvement vs attrition
SELECT JobInvolvementLabel,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY JobInvolvement, JobInvolvementLabel
ORDER BY JobInvolvement;

-- Q27: Relationship satisfaction vs attrition
SELECT RelationshipSatisfactionLabel,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY RelationshipSatisfaction, RelationshipSatisfactionLabel
ORDER BY RelationshipSatisfaction;

-- Q28: Education field vs attrition
SELECT EducationField,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY EducationField
ORDER BY attrition_rate DESC;

-- Q29: Job level vs attrition
SELECT JobLevel,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate,
       ROUND(AVG(MonthlyIncome), 0) AS avg_income
FROM v_employee_clean
GROUP BY JobLevel
ORDER BY JobLevel;

-- Q30: Percent salary hike vs attrition
SELECT 
    CASE 
        WHEN PercentSalaryHike <= 13 THEN '11-13%'
        WHEN PercentSalaryHike <= 16 THEN '14-16%'
        WHEN PercentSalaryHike <= 20 THEN '17-20%'
        ELSE '21%+'
    END AS hike_band,
    COUNT(*) AS headcount,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY 
    CASE 
        WHEN PercentSalaryHike <= 13 THEN '11-13%'
        WHEN PercentSalaryHike <= 16 THEN '14-16%'
        WHEN PercentSalaryHike <= 20 THEN '17-20%'
        ELSE '21%+'
    END;

-- Q31: Combined risk - OverTime + Low Job Satisfaction
SELECT 
    COUNT(*) AS high_risk_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS already_left,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
WHERE OverTime = 'Yes' AND JobSatisfaction <= 2;

-- Q32: Combined risk - Young + Low Income + No Stock Options
SELECT 
    COUNT(*) AS high_risk_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS already_left,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
WHERE Age < 35 AND MonthlyIncome < 5000 AND StockOptionLevel = 0;

-- Q33: Sales department deep dive
SELECT JobRole, OverTime, 
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
WHERE Department = 'Sales'
GROUP BY JobRole, OverTime
ORDER BY attrition_rate DESC;

-- Q34: Research & Development deep dive
SELECT JobRole,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate,
       ROUND(AVG(MonthlyIncome), 0) AS avg_income
FROM v_employee_clean
WHERE Department = 'Research & Development'
GROUP BY JobRole
ORDER BY attrition_rate DESC;

-- Q35: Human Resources deep dive
SELECT JobRole, Gender,
       COUNT(*) AS headcount,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
WHERE Department = 'Human Resources'
GROUP BY JobRole, Gender;

-- Q36: Retention rate by department
SELECT Department,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'No' THEN 1 ELSE 0 END) / COUNT(*), 2) AS retention_rate
FROM v_employee_clean
GROUP BY Department
ORDER BY retention_rate DESC;

-- Q37: Average total working years for attrited employees
SELECT 
    ROUND(AVG(TotalWorkingYears), 1) AS avg_total_experience_attrited,
    ROUND(AVG(YearsAtCompany), 1) AS avg_company_tenure_attrited
FROM v_employee_clean
WHERE Attrition = 'Yes';

-- Q38: Employees with no promotion in 5+ years and high performance
SELECT 
    COUNT(*) AS stagnant_high_performers,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count
FROM v_employee_clean
WHERE YearsSinceLastPromotion >= 5 AND PerformanceRating >= 3;

-- Q39: Manager dashboard - Attrition by YearsWithCurrManager
SELECT 
    CASE 
        WHEN YearsWithCurrManager <= 1 THEN '0-1 year'
        WHEN YearsWithCurrManager <= 3 THEN '2-3 years'
        WHEN YearsWithCurrManager <= 6 THEN '4-6 years'
        ELSE '7+ years'
    END AS manager_tenure,
    COUNT(*) AS headcount,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean
GROUP BY 
    CASE 
        WHEN YearsWithCurrManager <= 1 THEN '0-1 year'
        WHEN YearsWithCurrManager <= 3 THEN '2-3 years'
        WHEN YearsWithCurrManager <= 6 THEN '4-6 years'
        ELSE '7+ years'
    END;

-- Q40: Executive summary - Top risk factors ranked by attrition lift
-- (Simple comparison of high-risk segments)
SELECT 'OverTime = Yes' AS risk_factor,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate
FROM v_employee_clean WHERE OverTime = 'Yes'
UNION ALL
SELECT 'JobSatisfaction = Low (1)',
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM v_employee_clean WHERE JobSatisfaction = 1
UNION ALL
SELECT 'WorkLifeBalance = Bad (1)',
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM v_employee_clean WHERE WorkLifeBalance = 1
UNION ALL
SELECT 'StockOptionLevel = 0',
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM v_employee_clean WHERE StockOptionLevel = 0
UNION ALL
SELECT 'Age < 30',
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2)
FROM v_employee_clean WHERE Age < 30
ORDER BY attrition_rate DESC;

-- End of business_questions.sql
