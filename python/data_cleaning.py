import pandas as pd

# ============================================
# Employee Attrition Analysis - Data Cleaning
# ============================================

# Load dataset
df = pd.read_csv('../data/HR_Employee_Attrition.csv')

print("=== Dataset Info ===")
print(f"Rows: {df.shape[0]}, Columns: {df.shape[1]}")
print()

# Check null values
print("=== Null Values ===")
print(df.isnull().sum())
print()

# Check duplicates
print(f"Duplicate rows: {df.duplicated().sum()}")
df = df.drop_duplicates()

# Standardize text columns
df['Attrition']  = df['Attrition'].str.strip().str.title()
df['Department'] = df['Department'].str.strip().str.title()
df['JobRole']    = df['JobRole'].str.strip().str.title()
df['OverTime']   = df['OverTime'].str.strip().str.title()

# Create salary band column
def salary_band(income):
    if income < 3000:
        return 'Low'
    elif income <= 7000:
        return 'Mid'
    else:
        return 'High'

df['SalaryBand'] = df['MonthlyIncome'].apply(salary_band)

# Create age group column
def age_group(age):
    if age < 30:
        return 'Under 30'
    elif age <= 40:
        return '30-40'
    else:
        return 'Over 40'

df['AgeGroup'] = df['Age'].apply(age_group)

# Create tenure bucket column
def tenure_bucket(years):
    if years <= 2:
        return '0-2 yrs'
    elif years <= 5:
        return '3-5 yrs'
    elif years <= 10:
        return '6-10 yrs'
    else:
        return '10+ yrs'

df['TenureBucket'] = df['YearsAtCompany'].apply(tenure_bucket)

print()
print("=== Cleaned Dataset Sample ===")
print(df[['Age', 'AgeGroup', 'MonthlyIncome', 'SalaryBand',
          'YearsAtCompany', 'TenureBucket', 'Attrition']].head(10))

# Save cleaned file
df.to_csv('../data/HR_Employee_Attrition_Cleaned.csv', index=False)
print()
print("Cleaned dataset saved to data/HR_Employee_Attrition_Cleaned.csv")
