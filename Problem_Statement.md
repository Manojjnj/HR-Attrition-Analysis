# KPI Definitions

All KPIs are calculated from the cleaned employee population (v_employee_clean / Excel Table / Tableau data source).

---

## Primary KPIs

| KPI                    | Definition                                                                 | Formula / Logic                                      | Target Direction |
|------------------------|----------------------------------------------------------------------------|------------------------------------------------------|------------------|
| Total Employees        | Count of employees in the dataset                                          | COUNT(*)                                             | Context          |
| Attrition Count        | Number of employees who left                                               | COUNT where Attrition = 'Yes'                        | Lower            |
| Active Employees       | Number of employees who stayed                                             | COUNT where Attrition = 'No'                         | Higher           |
| Attrition Rate         | Percentage of employees who left                                           | Attrition Count / Total Employees                    | Lower            |
| Retention Rate         | Percentage of employees who stayed                                         | 1 – Attrition Rate                                   | Higher           |
| Average Age            | Mean age of employees                                                      | AVG(Age)                                             | Context          |
| Average Monthly Income | Mean monthly salary                                                        | AVG(MonthlyIncome)                                   | Context          |
| Average Years at Company | Mean tenure at the organization                                          | AVG(YearsAtCompany)                                  | Higher (stability) |

---

## Secondary / Diagnostic KPIs

| KPI                          | Definition                                              | Notes                                      |
|------------------------------|---------------------------------------------------------|--------------------------------------------|
| Overtime Percentage          | % of employees working overtime                         | Strong leading indicator                   |
| Attrition among Overtime     | Attrition rate within the OverTime = Yes population     | Compare to overall rate                    |
| Avg Income – Attrited        | Average MonthlyIncome of those who left                 | Usually lower than retained                |
| Avg Income – Retained        | Average MonthlyIncome of those who stayed               | —                                          |
| Income Gap                   | Retained avg income – Attrited avg income               | Positive gap indicates pay risk            |
| Avg Years Since Last Promotion | Mean time since last promotion                        | Higher values linked to stagnation risk    |
| % with Stock Options         | % of employees with StockOptionLevel > 0                | Protective factor                          |
| Avg Job Satisfaction         | Mean of JobSatisfaction (1–4 scale)                     | Leading indicator                          |
| Avg Work-Life Balance        | Mean of WorkLifeBalance (1–4 scale)                     | Leading indicator                          |
| High-Risk Headcount          | Active employees matching high-risk criteria            | For proactive retention lists              |

---

## Segment KPIs (examples)

- Attrition Rate by Department
- Attrition Rate by Job Role
- Attrition Rate by Age Group
- Attrition Rate by Gender
- Attrition Rate by Marital Status
- Attrition Rate by Education Level
- Attrition Rate by Income Band
- Attrition Rate by Tenure Band
- Attrition Rate by Business Travel frequency

These are produced both in SQL (GROUP BY) and in Tableau / Excel pivots.

---

## Interpretation Guidelines

- An attrition rate **> 20%** in any major segment warrants immediate investigation.
- Compare segment rates to the overall company rate (relative risk).
- Always report headcount alongside rate to avoid over-interpreting small samples.
- Track the same KPI definitions over time for trend analysis.
