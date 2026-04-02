# Employee Attrition Analysis

## Overview
Analyzed 1,400+ employee records to identify key drivers of attrition across departments, job roles, salary bands, and tenure groups using SQL, Python, and Excel.

## Tools Used
| Tool | Purpose |
|------|---------|
| SQL | Querying and aggregating attrition metrics |
| Python (Pandas) | Data cleaning and feature engineering |
| Excel | Pivot table dashboard for business reporting |

## Project Structure
```
employee-attrition-analysis/
│
├── data/
│   └── HR_Employee_Attrition.csv         ← Raw dataset (download from Kaggle)
│
├── sql/
│   └── attrition_queries.sql             ← 10 SQL queries
│
├── python/
│   └── data_cleaning.py                  ← Pandas cleaning script
│
├── dashboard/
│   └── Attrition_Dashboard.xlsx          ← Excel pivot dashboard
│
└── README.md
```

## Dataset
- **Source:** IBM HR Analytics Employee Attrition — [Kaggle Link](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)
- **Records:** 1,470 employees, 35 columns
- **Download:** Save as `data/HR_Employee_Attrition.csv`

## Steps Performed

### 1. Data Cleaning (Python)
- Checked for null values and duplicate records
- Standardized inconsistent text labels across Department, JobRole, OverTime columns
- Engineered 3 new columns: `SalaryBand`, `AgeGroup`, `TenureBucket`

### 2. SQL Analysis
- 10 queries using GROUP BY, JOINs, CASE statements, and window functions
- Calculated attrition rate, average tenure, and overtime impact by segment

### 3. Excel Dashboard
Pivot tables covering:
- Attrition by Department
- Attrition by Salary Band
- Attrition by Age Group
- Attrition by Tenure Bucket
- Overtime vs Attrition comparison

## Key Findings
- Sales Representatives had the highest attrition rate (~40%)
- Employees working overtime churned at 2x the rate of non-overtime employees
- Most attrition occurred in the 0–2 year tenure bucket
- Low salary band employees had significantly higher churn than mid/high bands
