import pandas as pd
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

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
    
    # Filter the DataFrame (example: age > 27)
    filtered_df = df[df['Age'] > 27]
    print("Filtered DataFrame (Age > 27):")
    print(filtered_df)
    print()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving filtered DataFrame to: {random_filename}")
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as file:
        file.write("# Filtered DataFrame saved to this file\n\n")
        file.write("import pandas as pd\n\n")
        file.write("# Data for the filtered DataFrame\n")
        file.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n\n")
        file.write("# Create DataFrame from the data\n")
        file.write("filtered_df = pd.DataFrame(filtered_data)\n\n")
        file.write("print('Filtered DataFrame:')\n")
        file.write("print(filtered_df)\n")
    
    print(f"Successfully saved the filtered DataFrame to {random_filename}")
    return random_filename

if __name__ == "__main__":
    filter_and_save_dataframe()