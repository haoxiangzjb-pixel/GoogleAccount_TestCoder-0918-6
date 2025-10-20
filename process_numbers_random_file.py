import random
import string
from pathlib import Path

def process_numbers(numbers):
    """Process a list of numbers by squaring each number and filtering for even results."""
    return [x * x for x in numbers if (x * x) % 2 == 0]

def generate_random_filename(extension=".txt"):
    """Generate a random filename with the specified extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
    return f"{random_string}{extension}"

# Create a sample list of numbers
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Process the numbers
processed_numbers = process_numbers(numbers)

# Generate a random filename
random_filename = generate_random_filename()

# Prepare the output content
output_content = f"Original numbers: {numbers}\n"
output_content += f"Processed numbers (squared and filtered for even): {processed_numbers}\n"

# Write the result to the file with random name
with open(random_filename, 'w') as f:
    f.write(output_content)

print(f"Processing complete. Results saved to {random_filename}")
print(f"Original numbers: {numbers}")
print(f"Processed numbers (squared and filtered for even): {processed_numbers}")