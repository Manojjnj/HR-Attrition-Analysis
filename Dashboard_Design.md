# Tableau Calculated Fields

Use these calculated fields in the HR Attrition Executive Dashboard.

---

## 1. Core Flags & Rates

### Attrition Flag
```tableau
IF [Attrition] = "Yes" THEN 1 ELSE 0 END
```

### Attrition Rate
```tableau
SUM([Attrition Flag]) / COUNT([Employee Number])
```
Format as Percentage (1 decimal).

### Active Employees
```tableau
SUM(IF [Attrition] = "No" THEN 1 ELSE 0 END)
```

### Retention Rate
```tableau
1 - [Attrition Rate]
```

---

## 2. Demographic Groupings

### Age Group
```tableau
IF [Age] < 30 THEN "Under 30"
ELSEIF [Age] <= 39 THEN "30-39"
ELSEIF [Age] <= 49 THEN "40-49"
ELSE "50+"
END
```

### Income Band
```tableau
IF [Monthly Income] < 3000 THEN "Low (<$3k)"
ELSEIF [Monthly Income] < 6000 THEN "Medium ($3k-$6k)"
ELSEIF [Monthly Income] < 10000 THEN "High ($6k-$10k)"
ELSE "Very High ($10k+)"
END
```

### Tenure Band
```tableau
IF [Years At Company] < 2 THEN "0-1 years"
ELSEIF [Years At Company] <= 5 THEN "2-5 years"
ELSEIF [Years At Company] <= 10 THEN "6-10 years"
ELSE "10+ years"
END
```

### Distance Band
```tableau
IF [Distance From Home] <= 5 THEN "0-5 km"
ELSEIF [Distance From Home] <= 10 THEN "6-10 km"
ELSEIF [Distance From Home] <= 20 THEN "11-20 km"
ELSE "21+ km"
END
```

---

## 3. Label Mappings (Ordinal → Readable)

### Education Label
```tableau
CASE [Education]
  WHEN 1 THEN "Below College"
  WHEN 2 THEN "College"
  WHEN 3 THEN "Bachelor"
  WHEN 4 THEN "Master"
  WHEN 5 THEN "Doctor"
END
```

### Job Satisfaction Label
```tableau
CASE [Job Satisfaction]
  WHEN 1 THEN "Low"
  WHEN 2 THEN "Medium"
  WHEN 3 THEN "High"
  WHEN 4 THEN "Very High"
END
```

### Work Life Balance Label
```tableau
CASE [Work Life Balance]
  WHEN 1 THEN "Bad"
  WHEN 2 THEN "Good"
  WHEN 3 THEN "Better"
  WHEN 4 THEN "Best"
END
```

### Environment Satisfaction Label
```tableau
CASE [Environment Satisfaction]
  WHEN 1 THEN "Low"
  WHEN 2 THEN "Medium"
  WHEN 3 THEN "High"
  WHEN 4 THEN "Very High"
END
```

### Performance Rating Label
```tableau
CASE [Performance Rating]
  WHEN 1 THEN "Low"
  WHEN 2 THEN "Good"
  WHEN 3 THEN "Excellent"
  WHEN 4 THEN "Outstanding"
END
```

---

## 4. Risk & Insight Fields

### High Risk Flag
```tableau
IF [Over Time] = "Yes"
   AND ([Job Satisfaction] <= 2 OR [Work Life Balance] <= 2)
THEN "High Risk"
ELSE "Normal"
END
```

### Overtime Attrition Rate (table calculation or LOD)
```tableau
{ FIXED [Over Time] : SUM([Attrition Flag]) / COUNT([Employee Number]) }
```

### Department Attrition Rate (LOD)
```tableau
{ FIXED [Department] : SUM([Attrition Flag]) / COUNT([Employee Number]) }
```

### Relative Risk (vs overall)
```tableau
[Attrition Rate] / { SUM([Attrition Flag]) / COUNT([Employee Number]) }
```

---

## 5. KPI Helper Fields

### Average Monthly Income (Attrited)
```tableau
AVG(IF [Attrition] = "Yes" THEN [Monthly Income] END)
```

### Average Monthly Income (Retained)
```tableau
AVG(IF [Attrition] = "No" THEN [Monthly Income] END)
```

### Income Gap
```tableau
[Average Monthly Income (Retained)] - [Average Monthly Income (Attrited)]
```

---

## 6. Tooltip Friendly Fields

### Tooltip Attrition Text
```tableau
STR(ROUND([Attrition Rate]*100, 1)) + "% attrition (" + 
STR(SUM([Attrition Flag])) + " of " + STR(COUNT([Employee Number])) + " employees)"
```

---

## Usage Tips

- Place **Attrition Rate** on Color for bar charts (red-green diverging or sequential red).
- Use **Age Group**, **Income Band**, **Tenure Band** on Rows/Columns for structured views.
- Apply **High Risk Flag** as a filter or color legend on a dedicated “At Risk Employees” sheet.
- LOD expressions are powerful for comparing segment rates to the overall rate without table calculations.
