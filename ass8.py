# Assignment 8: Data cleaning, integration and transformation.
# Open dataset: Fisher Iris, 150 flowers, 4 measurements in cm and species.
# Source: https://archive.ics.uci.edu/dataset/53/iris
# Local CSV exported from sklearn.datasets.load_iris (corrected Iris version).
# The original has no missing values; we simulate two for cleaning practice.
import pandas as pd

# 1-3. Import pandas and load the open-source CSV.
df = pd.read_csv('iris.csv')
print('Original data:\n', df.head())

# 4. Inspect dimensions, descriptive statistics and missing values.
print('Shape:', df.shape)
print('Statistics:\n', df.describe())
print('Original missing values:\n', df.isnull().sum())
print('Original types:\n', df.dtypes)
# sepal_length/width and petal_length/width: numeric measurements (cm).
# species: categorical flower class (setosa, versicolor, virginica).

# Simulate missing entries so the cleaning method can be demonstrated.
df.loc[0, 'sepal_length'] = float('nan')
df.loc[1, 'species'] = None
print('Practice missing values:\n', df.isnull().sum())
# Fill numeric missing values with mean; categorical with mode.
df['sepal_length'] = df['sepal_length'].fillna(df['sepal_length'].mean())
df['species'] = df['species'].fillna(df['species'].mode()[0])

# 5. Convert data types and perform min-max normalization (0 to 1).
df['sepal_length'] = df['sepal_length'].astype(float)
df['species'] = df['species'].astype('category')
x = df['sepal_length']
df['normalized_length'] = (x - x.min()) / (x.max() - x.min())

# 6. Encode categorical values as numeric codes.
df['species_code'] = df['species'].cat.codes
# Integration: join a lookup table containing species information.
lookup = pd.DataFrame({'species': ['setosa','versicolor','virginica'],
                       'group_id': [1,2,3]})
df = pd.merge(df, lookup, on='species', how='left')
print('Cleaned data:\n', df.head().to_string(index=False))
print('Final types:\n', df.dtypes)
print('Remaining missing values:\n', df.isnull().sum())
