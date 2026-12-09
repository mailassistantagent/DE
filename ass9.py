# Assignment 9: Academic performance dataset, cleaning and data reduction.
import pandas as pd

# 1. Create dataset and scan all variables for missing/inconsistent values.
df = pd.DataFrame({
    'Name': ['Yash','Om','Rahul','Amit','Rohan','Raj','Sam','Neha'],
    'Marks': [80,75,None,90,85,78,82,300],
    'Attendance': [90,85,80,95,88,92,87,50],
    'Branch': ['CS','cs','IT','IT','CS','CS','IT','IT']
})
print('Raw dataset:\n', df)
print('Missing values:\n', df.isnull().sum())
# Marks and Attendance are percentages; Branch labels use uppercase.
df['Branch'] = df['Branch'].str.upper().str.strip()
# Treat impossible scores as missing, then impute numeric median.
for col in ['Marks','Attendance']:
    df.loc[~df[col].between(0,100) & df[col].notna(), col] = float('nan')
    df[col] = df[col].fillna(df[col].median())
for col in ['Name','Branch']:
    df[col] = df[col].fillna(df[col].mode()[0])
print('Cleaned data:\n', df)

# 2. Scan all numeric variables for outliers using IQR.
# Values outside Q1-1.5*IQR and Q3+1.5*IQR are statistical outliers.
for col in df.select_dtypes(include='number').columns:
    q1 = df[col].quantile(0.25)
    q3 = df[col].quantile(0.75)
    iqr = q3 - q1
    low, high = q1-1.5*iqr, q3+1.5*iqr
    print(col, 'outliers:', df.loc[~df[col].between(low,high),col].tolist())
    # Cap statistical outliers to preserve rows (if present).
    df[col] = df[col].clip(low, high)

# 3. Transform marks from 0-100 into 0-1 for easier comparison.
df['Marks_Scaled'] = df['Marks'] / 100
# Discretization: convert numeric marks into grade categories.
df['Grade'] = pd.cut(df['Marks'], bins=[0,60,80,100],
                     labels=['Average','Good','Excellent'], include_lowest=True)
# Data reduction: select only the variables needed for a grade report.
reduced = df[['Name','Grade']]
print('Transformed data:\n', df.to_string(index=False))
print('Reduced data:\n', reduced.to_string(index=False))
# Reason: median is robust to extreme values; IQR flags unusual observations;
# scaling changes units; discretization and column selection reduce complexity.
