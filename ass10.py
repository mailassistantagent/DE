# Assignment 10: Descriptive statistics using the open Iris dataset.
# Source: https://archive.ics.uci.edu/dataset/53/iris
# Local CSV exported from sklearn.datasets.load_iris (corrected Iris version).
import pandas as pd

df = pd.read_csv('iris.csv')
# 1. Group numeric sepal length by categorical species.
# Mean/median/mode: central tendency; variance/std: dispersion.
print('Grouped statistics (sepal length):\n',
      df.groupby('species')['sepal_length'].agg(['mean','median','min','max','std','var']))
print('Modes by species:\n', df.groupby('species')['sepal_length'].apply(lambda x: x.mode().tolist()))
# Create numeric code for each categorical response as a list.
codes = df['species'].map({'setosa':0,'versicolor':1,'virginica':2}).tolist()
print('Species codes:', codes)
# Numeric lists of measurements per category (alternative interpretation).
for species, group in df.groupby('species'):
    print(species, 'sepal lengths:', group['sepal_length'].tolist())

# 2. Display mean, std, quartiles, etc. for each Iris species.
# The assignment repeats versicolor; use all three distinct species.
for species in ['setosa','versicolor','virginica']:
    print('\nStatistics for', species)
    print(df[df['species']==species].describe().round(2))
# describe() returns count, mean, sample std, min, 25%, 50%, 75%, max.
# 50% is the median. var() and std() use sample variance by default.
