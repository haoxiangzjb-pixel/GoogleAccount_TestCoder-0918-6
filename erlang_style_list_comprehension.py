#!/usr/bin/env python3
"""
This script simulates Erlang-style list comprehension to generate a sequence
and saves it to a file with a random name.
"""

import random
import string

def generate_sequence():
    """Generate a sequence using Python list comprehension (similar to Erlang)."""
    # This mimics Erlang's [X*X || X <- lists:seq(1, 10)] syntax
    sequence = [x*x for x in range(1, 11)]
    return sequence

def generate_random_filename():
    """Generate a random filename with .txt extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"sequence_output_{random_string}.txt"

def save_sequence_to_random_file():
    """Generate sequence and save to a file with a random name."""
    sequence = generate_sequence()
    filename = generate_random_filename()
    
    with open(filename, 'w') as f:
        f.write(f"Sequence generated using list comprehension: {sequence}\n")
        f.write("This simulates Erlang's [X*X || X <- lists:seq(1, 10)] behavior\n")
    
    print(f"Sequence {sequence} saved to file: {filename}")
    return filename, sequence

if __name__ == "__main__":
    save_sequence_to_random_file()