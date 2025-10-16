import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}{extension}"

def filter_and_save_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank'],
        'Age': [25, 30, 35, 28, 22, 33],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 65000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print()
    
    # Filter the DataFrame: People with age > 25
    filtered_df = df[df['Age'] > 25]
    print("Filtered DataFrame (Age > 25):")
    print(filtered_df)
    print()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data as a dictionary\n")
        f.write(f"data = {filtered_df.to_dict('records')}\n\n")
        f.write("# Convert to DataFrame\n")
        f.write("df = pd.DataFrame(data)\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df)\n")
    
    print(f"Filtered DataFrame saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    filter_and_save_dataframe()