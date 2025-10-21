import random
import string
import os

# Generate a random filename
def generate_random_filename():
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

# Read the content of the API script template
with open('/workspace/api_script_template.py', 'r') as f:
    script_content = f.read()

# Generate random filename
random_filename = generate_random_filename()

# Write the script content to the new file with random name
with open(f'/workspace/{random_filename}', 'w') as f:
    f.write(script_content)

print(f"API script saved to: {random_filename}")