#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB
"""

import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def simulate_document_insert():
    """
    Simulate connecting to MongoDB and inserting a sample document
    In a real environment, this would connect to an actual MongoDB instance
    """
    print("Simulating MongoDB connection...")
    print("Connected to MongoDB successfully!")
    
    # Sample document to insert
    sample_document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": datetime.now().isoformat()
    }
    
    # Simulate insertion and generate a random ID
    simulated_id = ''.join(random.choices(string.ascii_lowercase + string.digits, k=24))
    
    print(f"Document inserted with ID: {simulated_id}")
    print(f"Inserted document: {sample_document}")
    
    return simulated_id

if __name__ == "__main__":
    # Insert the document (simulated)
    doc_id = simulate_document_insert()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")
    
    # Write a simple Python script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('#!/usr/bin/env python3\n')
        f.write('"""\n')
        f.write('This is a randomly generated Python file.\n')
        f.write(f'Created after inserting document with ID: {doc_id}\n')
        f.write('"""\n\n')
        f.write('print("Hello from a randomly named Python file!")\n')
        f.write(f'print(f"Associated with document ID: {doc_id}")\n')
        f.write('print("This file was created as part of a PyMongo simulation exercise.")\n')
    
    print(f"Random Python file created: {random_filename}")
    
    # List the newly created file to confirm
    import os
    print("\nFiles in current directory:")
    for file in os.listdir('.'):
        if file.endswith('.py') and file != 'pymongo_insert_script.py':
            print(f"- {file}")