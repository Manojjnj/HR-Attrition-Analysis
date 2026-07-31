# HR Attrition Analysis

![Project Banner](https://img.shields.io/badge/HR%20Analytics-Employee%20Attrition-1B3A4B?style=for-the-badge&logo=google-analytics&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Database%20Analysis-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-Pivot%20%26%20Dashboard-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![Tableau](https://img.shields.io/badge/Tableau-Executive%20Dashboard-E97627?style=for-the-badge&logo=tableau&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

> A complete, industry-style People Analytics project that identifies why employees leave and delivers actionable retention recommendations using **SQL**, **Microsoft Excel**, and **Tableau**.

---

## Project Overview

**HR-Attrition-Analysis** is a full-stack analytics portfolio project built to mirror the way consulting firms (Deloitte, EY, KPMG, PwC, Accenture, Capgemini) and product companies (Microsoft, Amazon, IBM) approach employee attrition problems.

Using the publicly available **IBM HR Analytics Employee Attrition** dataset, the project:

- Cleans and models the data in SQL
- Answers 40+ business questions with optimized queries
- Builds interactive Excel pivot dashboards
- Designs a professional Tableau executive dashboard
- Produces a board-ready executive report and recommendations

The repository is intentionally structured, documented, and commented so that recruiters and hiring managers can immediately assess analytical rigor and communication skills.

---

## Problem Statement

Employee attrition creates significant direct and indirect costs: recruitment, onboarding, lost productivity, and knowledge drain. Organizations need clear answers to:

- What is our attrition rate and where is it concentrated?
- Which factors (overtime, satisfaction, compensation, tenure, demographics) drive employees to leave?
- Which segments should we prioritize for retention interventions?
- What concrete actions will improve retention and reduce replacement cost?

This project answers those questions with transparent methodology and stakeholder-ready outputs.

---

## Objectives

1. Quantify overall and segment-level attrition rates.
2. Identify the strongest drivers and high-risk employee segments.
3. Deliver multi-tool analysis (SQL + Excel + Tableau) reflecting real enterprise workflows.
4. Translate findings into prioritized, time-bound business recommendations.
5. Package everything as a clean, recruiter-ready GitHub repository.

---

## Business Questions (Sample)

- What is the overall attrition rate?
- Which departments and job roles have the highest / lowest attrition?
- How does overtime affect attrition?
- Is attrition higher among younger employees or early-tenure staff?
- Do satisfaction scores (Job, Environment, Work-Life Balance) predict leaving?
- Is there a compensation gap between those who leave and those who stay?
- Which combinations of factors create the highest-risk segments?
- What is the estimated replacement cost by department?

Full set of 40+ questions is implemented in `sql/business_questions.sql` and `sql/advanced_analysis.sql`.

---

## Dataset Information

| Item              | Detail                                                                 |
|-------------------|------------------------------------------------------------------------|
| Source            | [Kaggle – IBM HR Analytics Employee Attrition & Performance](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset) |
| Type              | Fictional dataset created by IBM data scientists                       |
| Records           | 1,470 employees                                                        |
| Features          | 35 columns (demographics, job, compensation, satisfaction, target)     |
| Target            | Attrition (Yes / No)                                                   |
| Approx. Attrition | ~16.1%                                                                 |

See `data/data_dictionary.md` for full column descriptions and value mappings.

**Download instruction:** Place the CSV as `data/HR_Employee_Attrition.csv` (see `data/README_DATA.md`).

---

## Tech Stack

| Layer            | Technology                          |
|------------------|-------------------------------------|
| Database & SQL   | MySQL / PostgreSQL / SQL Server compatible scripts |
| Spreadsheet      | Microsoft Excel (Power Query, PivotTables, Slicers) |
| Visualization    | Tableau Desktop / Tableau Public    |
| Documentation    | Markdown, professional structure    |
| Version Control  | Git + GitHub                        |
| Optional         | Python (pandas) for validation      |

---

## Project Workflow

```
Problem Framing → Data Acquisition → SQL Prep & Cleaning
        ↓
Exploratory Analysis → KPI & Business Questions → Advanced Queries
        ↓
Excel Pivot Dashboard → Tableau Executive Dashboard
        ↓
Executive Report + Recommendations → Portfolio Packaging
```

Detailed steps: `docs/Project_Workflow.md`

---

## SQL Analysis

Complete, commented scripts:

| File                        | Purpose                                      |
|-----------------------------|----------------------------------------------|
| `database_schema.sql`       | Database creation                            |
| `create_table.sql`          | Employees table + indexes + constraints      |
| `import_data.sql`           | CSV load instructions (MySQL / PG / SQL Server / Python) |
| `data_cleaning.sql`         | Null checks, duplicates, clean view with labels & bands |
| `exploratory_analysis.sql`  | Distributions and basic attrition rates      |
| `kpi_queries.sql`           | 12 core KPIs                                 |
| `business_questions.sql`    | 40+ business questions                       |
| `advanced_analysis.sql`     | Executive / Manager / HR dashboards, risk segments, cost proxy |

Key features:
- Analytical view `v_employee_clean` with readable labels and derived bands
- Optimized aggregations and relative risk calculations
- High-risk employee identification for proactive retention

---

## Excel Analysis

Documented end-to-end process in `excel/Pivot_Table_Analysis.md`:

- Power Query data cleaning and enrichment
- 8–10+ Pivot Tables covering department, role, demographics, satisfaction, overtime, income, tenure
- Pivot Charts with professional formatting
- Conditional formatting and KPI cards
- Slicers for interactive filtering
- One-page executive dashboard sheet

---

## Tableau Dashboard

Design specification: `tableau/Dashboard_Design.md`  
Calculated fields: `tableau/Calculated_Fields.md`

**Executive Dashboard includes:**
- KPI cards (Total Employees, Attrition Rate, Active Employees, Avg Salary, Avg Age, Avg Tenure)
- Attrition by Department & Job Role (horizontal bars)
- Age Group, Gender, Marital Status, OverTime analysis
- Satisfaction heatmaps / highlight tables
- Treemap hierarchical view
- Global filters and parameters
- Professional navy / teal / coral palette

Screenshots folder: `tableau/Dashboard_Screenshots/`

---

## Key Performance Indicators

| KPI                    | Description                              |
|------------------------|------------------------------------------|
| Total Employees        | Headcount in scope                       |
| Attrition Rate         | % of employees who left                  |
| Retention Rate         | % of employees who stayed                |
| Average Monthly Income | Mean compensation                        |
| Average Age            | Mean employee age                        |
| Average Years at Company | Mean tenure                            |
| Overtime %             | Share of workforce working overtime      |
| High-Risk Headcount    | Active employees matching risk criteria  |

Full definitions: `docs/KPI_Definitions.md`

---

## Business Insights (Summary)

1. **Overtime** is the strongest single categorical driver of attrition.
2. Attrition is concentrated in **early tenure** (0–5 years) and younger age groups.
3. **Low job satisfaction** and **poor work-life balance** significantly elevate risk.
4. Certain **job roles** (e.g., Sales Representative) show rates well above the company average.
5. Employees with **no stock options** leave at higher rates.
6. A practical high-risk segment (Overtime + low satisfaction + mid-early tenure) can be targeted for stay interviews.

Detailed narrative: `reports/Business_Insights.md` and `reports/Executive_Report.md`

---

## Recommendations

**Immediate (0–3 months)**  
- Reduce structural overtime where possible  
- Conduct stay interviews for high-risk active employees  
- Review pay competitiveness for highest-attrition roles  

**Short-term (3–9 months)**  
- Strengthen early-tenure onboarding and career conversations  
- Expand visibility of promotion criteria and internal mobility  
- Broaden long-term incentive eligibility  

**Medium-term (9–18 months)**  
- Workload and meeting-culture interventions  
- Manager capability programs focused on development and recognition  
- Quarterly attrition risk scorecard  

---

## Repository Structure

```
HR-Attrition-Analysis/
├── README.md
├── LICENSE
├── requirements.txt
├── .gitignore
├── CONTRIBUTING.md
│
├── data/
│   ├── HR_Employee_Attrition.csv      ← download & place here
│   ├── data_dictionary.md
│   └── README_DATA.md
│
├── sql/
│   ├── database_schema.sql
│   ├── create_table.sql
│   ├── import_data.sql
│   ├── data_cleaning.sql
│   ├── exploratory_analysis.sql
│   ├── kpi_queries.sql
│   ├── business_questions.sql
│   └── advanced_analysis.sql
│
├── excel/
│   ├── HR_Analysis.xlsx               ← build following guide
│   ├── Pivot_Table_Analysis.md
│   └── README_EXCEL.md
│
├── tableau/
│   ├── Dashboard_Design.md
│   ├── Calculated_Fields.md
│   └── Dashboard_Screenshots/
│
├── reports/
│   ├── Executive_Report.md
│   └── Business_Insights.md
│
├── images/
│   └── README_IMAGES.md               ← prompts for diagrams
│
└── docs/
    ├── Project_Workflow.md
    ├── Problem_Statement.md
    ├── KPI_Definitions.md
    ├── Dashboard_Explanation.md
    └── Future_Improvements.md
```

---

## Dashboard & Diagram Placeholders

Generate visuals using the prompts in `images/README_IMAGES.md`:

- `images/workflow.png` — end-to-end process
- `images/architecture.png` — system layers
- `images/er_diagram.png` — data model
- `images/dashboard_preview.png` — Tableau mockup

---

## Future Scope

- Predictive attrition model with explainability (SHAP)
- Integration with engagement survey and HRIS data
- Automated risk scoring and alerting
- Causal evaluation of retention interventions
- Production deployment on Tableau Server / Power BI

See `docs/Future_Improvements.md`.

---

## How to Run

### 1. Clone the repository
```bash
git clone https://github.com/<your-username>/HR-Attrition-Analysis.git
cd HR-Attrition-Analysis
```

### 2. Download the dataset
Follow `data/README_DATA.md` and place `HR_Employee_Attrition.csv` in the `data/` folder.

### 3. SQL
- Create database using `sql/database_schema.sql`
- Create table: `sql/create_table.sql`
- Import data (see `sql/import_data.sql` for MySQL / PostgreSQL / SQL Server / Python options)
- Run cleaning → exploratory → KPI → business questions → advanced scripts in order

### 4. Excel
- Open the CSV in Excel
- Follow `excel/Pivot_Table_Analysis.md` to build the interactive workbook

### 5. Tableau
- Connect to the CSV or SQL view
- Implement calculated fields from `tableau/Calculated_Fields.md`
- Build the dashboard using `tableau/Dashboard_Design.md`

### 6. Review reports
- `reports/Executive_Report.md`
- `reports/Business_Insights.md`

---

## Author

**Data Analyst Portfolio Project**  
Designed to demonstrate skills relevant to Data Analyst, Business Analyst, HR Analytics, and People Analytics roles at consulting firms and product companies.

Feel free to connect and adapt this repository for your own portfolio.

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## Acknowledgements

- IBM data scientists for creating the fictional HR Analytics dataset
- Kaggle community for hosting and documenting the data
- Open-source and educational resources that support continuous learning in analytics

---

## Badges & Quick Links

[![GitHub](https://img.shields.io/badge/GitHub-Repository-181717?style=flat&logo=github)](https://github.com/<your-username>/HR-Attrition-Analysis)
[![Dataset](https://img.shields.io/badge/Dataset-Kaggle-20BEFF?style=flat&logo=kaggle)](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)
[![SQL](https://img.shields.io/badge/SQL-Ready-4479A1?style=flat&logo=mysql)](sql/)
[![Tableau](https://img.shields.io/badge/Tableau-Dashboard-E97627?style=flat&logo=tableau)](tableau/)

---

**If this project helps you in your learning or job search, consider giving it a star on GitHub.**
