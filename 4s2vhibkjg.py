# Filtered DataFrame saved to this file
import pandas as pd

filtered_data = {'Name': ['Bob', 'David', 'Frank', 'Grace', 'Henry'], 'Age': [32, 47, 35, 29, 53], 'City': ['London', 'Tokyo', 'Berlin', 'Madrid', 'Rome'], 'Salary': [65000, 80000, 70000, 55000, 90000]}
df = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df)
