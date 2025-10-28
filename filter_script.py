import pandas as pd
import random
import string
import os

def create_and_filter_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    
    # Filter the DataFrame (e.g., people older than 29)
    filtered_df = df[df['Age'] > 29]
    print("\nFiltered DataFrame (Age > 29):")
    print(filtered_df)
    
    # Generate a random filename for the Python script
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Save the filtered DataFrame to a Python file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n\n")
        f.write("import pandas as pd\n\n")
        f.write("# Filtered DataFrame:\n")
        f.write(f"filtered_data = {filtered_df.to_dict()}\n")
        f.write("filtered_df = pd.DataFrame(filtered_data)\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(filtered_df)\n")
    
    print(f"\nFiltered DataFrame saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_and_filter_dataframe()