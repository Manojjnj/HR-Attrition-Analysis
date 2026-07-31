-- =============================================================================
-- HR ATTRITION ANALYSIS - DATA IMPORT
-- Instructions for loading the CSV into the employees table
-- =============================================================================

-- ---------------------------------------------------------------------------
-- OPTION 1: MySQL LOAD DATA
-- ---------------------------------------------------------------------------
-- Place the CSV on the server or enable LOCAL INFILE
/*
LOAD DATA LOCAL INFILE 'data/HR_Employee_Attrition.csv'
INTO TABLE employees
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    Age, Attrition, BusinessTravel, DailyRate, Department, DistanceFromHome,
    Education, EducationField, EmployeeCount, EmployeeNumber,
    EnvironmentSatisfaction, Gender, HourlyRate, JobInvolvement, JobLevel,
    JobRole, JobSatisfaction, MaritalStatus, MonthlyIncome, MonthlyRate,
    NumCompaniesWorked, Over18, OverTime, PercentSalaryHike, PerformanceRating,
    RelationshipSatisfaction, StandardHours, StockOptionLevel, TotalWorkingYears,
    TrainingTimesLastYear, WorkLifeBalance, YearsAtCompany, YearsInCurrentRole,
    YearsSinceLastPromotion, YearsWithCurrManager
);
*/

-- ---------------------------------------------------------------------------
-- OPTION 2: PostgreSQL COPY
-- ---------------------------------------------------------------------------
/*
COPY employees (
    Age, Attrition, BusinessTravel, DailyRate, Department, DistanceFromHome,
    Education, EducationField, EmployeeCount, EmployeeNumber,
    EnvironmentSatisfaction, Gender, HourlyRate, JobInvolvement, JobLevel,
    JobRole, JobSatisfaction, MaritalStatus, MonthlyIncome, MonthlyRate,
    NumCompaniesWorked, Over18, OverTime, PercentSalaryHike, PerformanceRating,
    RelationshipSatisfaction, StandardHours, StockOptionLevel, TotalWorkingYears,
    TrainingTimesLastYear, WorkLifeBalance, YearsAtCompany, YearsInCurrentRole,
    YearsSinceLastPromotion, YearsWithCurrManager
)
FROM 'data/HR_Employee_Attrition.csv'
DELIMITER ','
CSV HEADER;
*/

-- ---------------------------------------------------------------------------
-- OPTION 3: SQL Server BULK INSERT
-- ---------------------------------------------------------------------------
/*
BULK INSERT employees
FROM 'C:\path\to\HR_Employee_Attrition.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    TABLOCK
);
*/

-- ---------------------------------------------------------------------------
-- OPTION 4: Python / pandas (recommended for local development)
-- ---------------------------------------------------------------------------
/*
import pandas as pd
from sqlalchemy import create_engine

df = pd.read_csv('data/HR_Employee_Attrition.csv')
engine = create_engine('mysql+pymysql://user:pass@localhost/hr_attrition')
df.to_sql('employees', engine, if_exists='append', index=False)
*/

-- ---------------------------------------------------------------------------
-- VALIDATION AFTER IMPORT
-- ---------------------------------------------------------------------------
-- SELECT COUNT(*) AS total_rows FROM employees;          -- Expect 1470
-- SELECT Attrition, COUNT(*) FROM employees GROUP BY Attrition;
-- SELECT COUNT(DISTINCT EmployeeNumber) FROM employees;  -- Expect 1470

-- End of import_data.sql
