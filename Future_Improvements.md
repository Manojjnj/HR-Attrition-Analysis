# Dashboard Explanation

## Purpose

The Tableau Executive Dashboard is designed to give HR and business leaders a single-pane view of employee attrition. It answers:

1. What is our current attrition rate?
2. Where is attrition concentrated (department, role, demographics)?
3. Which factors (overtime, satisfaction, tenure, compensation) are most associated with leaving?
4. Who should we prioritize for retention conversations?

---

## Layout Walkthrough

### Top Row — KPI Cards
Six big-number cards provide the company-wide snapshot:
- Total Employees
- Attrition Rate
- Active Employees
- Average Monthly Salary
- Average Age
- Average Years at Company

These cards update when any global filter is applied.

### Filter Bar
Global filters for Department, Gender, OverTime, Age Group, Job Level, and Education allow rapid segmentation without changing the underlying worksheets.

### Middle Section — Comparative Analysis
- **Attrition by Department**: Horizontal bars sorted by rate. Quickly shows which business units need attention.
- **Attrition by Job Role**: Same visual, more granular. Reveals that role-level variation often exceeds department-level variation.

### Lower Middle — Demographic & Behavioral Drivers
- **Age Group**: Shows the elevated risk among younger employees.
- **OverTime Impact**: Side-by-side or donut comparison of attrition rates for Yes vs No.

### Bottom Section — Multi-dimensional Views
- Satisfaction heatmap or highlight table (Job Satisfaction × Environment / Work-Life Balance).
- Optional treemap of headcount contribution by Department → Job Role.
- Small multiples or bar charts for Gender, Marital Status, and Business Travel.

---

## How Stakeholders Use It

| Stakeholder          | Typical Path                                              |
|----------------------|-----------------------------------------------------------|
| CHRO / VP HR         | KPI cards → Department view → request deep-dive           |
| HR Business Partner  | Filter to their Department → Job Role → High-risk list    |
| Department Head      | Filter to own Department → compare roles and overtime     |
| People Analytics     | Export data, validate rates, feed predictive models       |

---

## Design Principles Applied

- **Glanceability**: Critical numbers visible in < 5 seconds.
- **Consistency**: Same color encoding (red = attrition risk) throughout.
- **Progressive disclosure**: Overview first, then drill-down.
- **Actionability**: High-risk definitions and clear next-step recommendations in accompanying reports.

---

## Technical Notes

- Preferred connection: Tableau Extract for performance and portability.
- Calculated fields documented in `tableau/Calculated_Fields.md`.
- Screenshots for GitHub and presentations stored in `tableau/Dashboard_Screenshots/`.
