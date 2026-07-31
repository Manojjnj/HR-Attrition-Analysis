-- =============================================================================
-- HR ATTRITION ANALYSIS - TABLE CREATION
-- Creates the main employees table matching the IBM HR Analytics dataset
-- =============================================================================

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    -- Identifiers
    EmployeeNumber          INT             NOT NULL,
    EmployeeCount           INT             DEFAULT 1,
    
    -- Target
    Attrition               VARCHAR(3)      NOT NULL,   -- Yes / No
    
    -- Demographics
    Age                     INT             NOT NULL,
    Gender                  VARCHAR(10)     NOT NULL,
    MaritalStatus           VARCHAR(20)     NOT NULL,
    Education               INT             NOT NULL,   -- 1-5
    EducationField          VARCHAR(50)     NOT NULL,
    DistanceFromHome        INT             NOT NULL,
    Over18                  CHAR(1)         DEFAULT 'Y',
    
    -- Employment
    Department              VARCHAR(50)     NOT NULL,
    JobRole                 VARCHAR(50)     NOT NULL,
    JobLevel                INT             NOT NULL,   -- 1-5
    BusinessTravel          VARCHAR(30)     NOT NULL,
    OverTime                VARCHAR(3)      NOT NULL,   -- Yes / No
    NumCompaniesWorked      INT             NOT NULL,
    TotalWorkingYears       INT             NOT NULL,
    YearsAtCompany          INT             NOT NULL,
    YearsInCurrentRole      INT             NOT NULL,
    YearsSinceLastPromotion INT             NOT NULL,
    YearsWithCurrManager    INT             NOT NULL,
    TrainingTimesLastYear   INT             NOT NULL,
    
    -- Compensation
    DailyRate               INT             NOT NULL,
    HourlyRate              INT             NOT NULL,
    MonthlyIncome           INT             NOT NULL,
    MonthlyRate             INT             NOT NULL,
    PercentSalaryHike       INT             NOT NULL,
    StockOptionLevel        INT             NOT NULL,   -- 0-3
    StandardHours           INT             DEFAULT 80,
    
    -- Satisfaction & Performance
    EnvironmentSatisfaction INT             NOT NULL,   -- 1-4
    JobSatisfaction         INT             NOT NULL,   -- 1-4
    RelationshipSatisfaction INT            NOT NULL,   -- 1-4
    WorkLifeBalance         INT             NOT NULL,   -- 1-4
    JobInvolvement          INT             NOT NULL,   -- 1-4
    PerformanceRating       INT             NOT NULL,   -- 1-4
    
    -- Constraints
    CONSTRAINT pk_employees PRIMARY KEY (EmployeeNumber),
    CONSTRAINT chk_attrition CHECK (Attrition IN ('Yes', 'No')),
    CONSTRAINT chk_gender CHECK (Gender IN ('Male', 'Female')),
    CONSTRAINT chk_overtime CHECK (OverTime IN ('Yes', 'No')),
    CONSTRAINT chk_education CHECK (Education BETWEEN 1 AND 5),
    CONSTRAINT chk_joblevel CHECK (JobLevel BETWEEN 1 AND 5),
    CONSTRAINT chk_env_sat CHECK (EnvironmentSatisfaction BETWEEN 1 AND 4),
    CONSTRAINT chk_job_sat CHECK (JobSatisfaction BETWEEN 1 AND 4),
    CONSTRAINT chk_rel_sat CHECK (RelationshipSatisfaction BETWEEN 1 AND 4),
    CONSTRAINT chk_wlb CHECK (WorkLifeBalance BETWEEN 1 AND 4),
    CONSTRAINT chk_job_inv CHECK (JobInvolvement BETWEEN 1 AND 4),
    CONSTRAINT chk_perf CHECK (PerformanceRating BETWEEN 1 AND 4)
);

-- Indexes for common analytical filters
CREATE INDEX idx_employees_attrition ON employees (Attrition);
CREATE INDEX idx_employees_department ON employees (Department);
CREATE INDEX idx_employees_jobrole ON employees (JobRole);
CREATE INDEX idx_employees_gender ON employees (Gender);
CREATE INDEX idx_employees_overtime ON employees (OverTime);
CREATE INDEX idx_employees_age ON employees (Age);
CREATE INDEX idx_employees_monthlyincome ON employees (MonthlyIncome);

-- Comment
-- Table created successfully. Proceed to import_data.sql
