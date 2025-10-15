import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Simulate connecting to MongoDB and inserting a sample document"""
    try:
        # Simulate connection to MongoDB (in a real scenario, this would connect to a running MongoDB instance)
        print("Connecting to MongoDB...")
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "2023-01-01T00:00:00Z"  # Simulated timestamp
        }
        
        # Simulate insertion and generate a fake ID
        simulated_id = ''.join(random.choices(string.ascii_lowercase + string.digits, k=24))
        print(f"Document inserted with ID: {simulated_id}")
        
        return simulated_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Insert a document
    doc_id = insert_document()
    
    if doc_id:
        print(f"Script saved to: {random_filename}")
        
        # Save this script to the randomly named file
        with open(__file__, 'r') as original_file:
            script_content = original_file.read()
        
        with open(random_filename, 'w') as new_file:
            new_file.write(script_content)
        
        print(f"Original script copied to: {random_filename}")
    else:
        print("Failed to insert document, script not copied.")