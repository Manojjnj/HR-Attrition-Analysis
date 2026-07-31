# Excel Analysis — Pivot Tables, Charts & Interactive Dashboard

**File:** `HR_Analysis.xlsx` (create from the CSV using the steps below)  
**Tools used:** Microsoft Excel / Microsoft 365, Power Query, PivotTables, PivotCharts, Slicers, Conditional Formatting

---

## 1. Data Import & Cleaning (Power Query)

1. **Data → Get Data → From File → From Folder / From Text/CSV**
2. Select `HR_Employee_Attrition.csv`
3. In Power Query Editor:
   - Confirm data types (Age, MonthlyIncome, YearsAtCompany → Whole Number / Decimal)
   - Remove constant columns: `EmployeeCount`, `Over18`, `StandardHours` (optional)
   - Add custom columns for readable labels:
     - Education Label (using conditional column or formula)
     - Age Group, Income Band, Tenure Band (same logic as SQL view)
   - Check for nulls / duplicates (none expected)
4. **Close & Load** to a Table named `EmployeeData`

---

## 2. Key Pivot Tables

### Pivot 1 — Overall Attrition Snapshot
| Rows | Values |
|------|--------|
| Attrition | Count of EmployeeNumber |
| | % of Grand Total |

### Pivot 2 — Department Attrition
| Rows | Values | Values |
|------|--------|--------|
| Department | Count of EmployeeNumber | Count of Attrition (Yes) → Show Values As % of Row Total |

### Pivot 3 — Job Role Attrition (sorted descending by rate)
| Rows | Values |
|------|--------|
| JobRole | Count + % Attrition |

### Pivot 4 — Gender & Marital Status
| Rows | Columns | Values |
|------|---------|--------|
| Gender | MaritalStatus | Count + Attrition Rate |

### Pivot 5 — Age Group × Attrition
| Rows | Values |
|------|--------|
| AgeGroup | Count, Attrition Rate, Average of MonthlyIncome |

### Pivot 6 — OverTime Impact
| Rows | Values |
|------|--------|
| OverTime | Count, Attrition Rate |

### Pivot 7 — Satisfaction Dimensions
Create separate pivots (or one with multiple value fields) for:
- JobSatisfaction
- EnvironmentSatisfaction
- WorkLifeBalance
- RelationshipSatisfaction

### Pivot 8 — Income Band Analysis
| Rows | Values |
|------|--------|
| IncomeBand | Count, Attrition Rate, Avg MonthlyIncome |

### Pivot 9 — Tenure Band
| Rows | Values |
|------|--------|
| TenureBand | Count, Attrition Rate |

### Pivot 10 — Business Travel
| Rows | Values |
|------|--------|
| BusinessTravel | Count, Attrition Rate |

---

## 3. Pivot Charts

Recommended charts:
- **Bar Chart** — Attrition Rate by Department / Job Role
- **Clustered Column** — Gender × Attrition
- **Stacked Bar** — Age Group composition with Attrition
- **Pie / Donut** — Overall Attrition Yes vs No
- **Line Chart** — (if you create a tenure progression view)
- **Combo Chart** — Headcount (columns) + Attrition Rate (line) by Department

---

## 4. Conditional Formatting

Apply to Attrition Rate columns:
- **Color Scale**: Green (low) → Yellow → Red (high)
- **Data Bars** for headcount
- **Icon Sets** for satisfaction scores (1–4)

Highlight high-risk cells (Attrition Rate > 20%) with red fill.

---

## 5. Slicers & Interactive Dashboard

1. Create a new sheet named **Dashboard**
2. Insert key PivotCharts
3. Add **Slicers** for:
   - Department
   - Gender
   - OverTime
   - AgeGroup
   - JobLevel
4. Connect all slicers to relevant pivot tables (Report Connections)
5. Add **Timeline** if you later add date fields (not present in original data)
6. Layout:
   - Top row: KPI cards (Total Employees, Attrition Rate, Active Employees, Avg Salary, Avg Age) — use formulas or GETPIVOTDATA
   - Middle: Department & Job Role charts
   - Bottom: Satisfaction, OverTime, Demographics

---

## 6. KPI Cards (using formulas)

Example formulas (assuming Pivot Table names):

```excel
=GETPIVOTDATA("EmployeeNumber", Pivot1)                    -- Total
=COUNTIF(EmployeeData[Attrition],"Yes") / COUNTA(EmployeeData[Attrition])  -- Rate
=AVERAGE(EmployeeData[MonthlyIncome])
=AVERAGE(EmployeeData[Age])
=AVERAGE(EmployeeData[YearsAtCompany])
```

---

## 7. Recommended Named Ranges & Best Practices

- Convert source data to an Excel Table (`Ctrl + T`)
- Use structured references
- Protect the Dashboard sheet while leaving slicers interactive
- Document assumptions in a separate “Notes” sheet

---

## 8. Deliverable Checklist

- [x] Clean data table
- [x] At least 8–10 meaningful Pivot Tables
- [x] Pivot Charts with professional formatting
- [x] Slicers for interactivity
- [x] Conditional formatting on key metrics
- [x] One-page executive Dashboard view
- [x] Clear titles, labels, and number formatting (%, currency, 1 decimal)

This Excel workbook complements the SQL analysis and feeds insights into the Tableau dashboard narrative.
