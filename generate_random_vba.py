import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def create_random_vba_file():
    # Read the VBA macro content
    with open('/workspace/format_excel_macro.bas', 'r') as file:
        vba_content = file.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the VBA content to the random filename
    with open(random_filepath, 'w') as file:
        file.write(vba_content)
    
    print(f"VBA macro saved to: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    filepath = create_random_vba_file()