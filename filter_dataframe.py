import pandas as pd
import random
import string

# Create a sample DataFrame
df = pd.DataFrame({
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 40, 28],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney']
})

# Filter the DataFrame (example: age greater than 30)
filtered_df = df[df['Age'] > 30]

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
with open(random_name, 'w') as f:
    f.write("import pandas as pd\n\n")
    f.write(f"# Filtered DataFrame data\n")
    f.write(f"data = {filtered_df.to_dict(orient='list')}\n")
    f.write(f"df = pd.DataFrame(data)\n")
    f.write(f"print(df)\n")

print(f"Filtered DataFrame saved to {random_name}")
