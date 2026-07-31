# Dataset Instructions

## Download the Dataset

The original IBM HR Analytics Employee Attrition dataset is hosted on Kaggle:

**Link:** https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset

1. Download `WA_Fn-UseC_-HR-Employee-Attrition.csv`
2. Rename it to `HR_Employee_Attrition.csv`
3. Place the file in this `data/` folder

```
data/
├── HR_Employee_Attrition.csv   ← place the downloaded file here
├── data_dictionary.md
└── README_DATA.md
```

## Quick Validation (Optional)

After placing the file you can run a quick check with Python:

```bash
python -c "import pandas as pd; df = pd.read_csv('HR_Employee_Attrition.csv'); print(df.shape); print(df['Attrition'].value_counts())"
```

Expected output:
- Shape: (1470, 35)
- Attrition Yes ≈ 237, No ≈ 1233

## License Note

This is a **fictional** dataset created by IBM data scientists for educational and research purposes. It does not contain real employee data.
