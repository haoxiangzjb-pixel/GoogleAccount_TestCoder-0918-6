import pymongo
import random
import string
import sys
import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    # Connect to MongoDB (assuming default localhost:27017)
    try:
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": str(datetime.datetime.now()),
            "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"Could not connect to MongoDB or error occurred: {e}")
        return None

def main():
    inserted_id = insert_document()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    if inserted_id:
        # Create a script content for successful insertion
        script_content = '''# This is a randomly generated Python script
# Generated after successful MongoDB insertion
# Document ID: ''' + str(inserted_id) + '''

import pymongo

def verify_inserted_document():
    """Verify the document still exists in the database"""
    try:
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Find the document we inserted (using string conversion)
        doc = collection.find_one({"_id": ''' + repr(inserted_id) + '''})
        if doc:
            print("Document still exists in the database")
        else:
            print("Document not found in the database")
            
        client.close()
    except Exception as e:
        print(f"Error verifying document: {e}")

if __name__ == "__main__":
    print("Verification script running...")
    verify_inserted_document()
'''
    else:
        # Create a script with a placeholder if MongoDB insertion failed
        script_content = '''# This is a randomly generated Python script
# MongoDB insertion failed, but this random script was still created
# This file demonstrates the random filename generation functionality

import random
import string

def demonstrate_random_functionality():
    """Demonstrate that random functionality still works"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    print(f"Random string generated: {random_string}")
    print("Random script created successfully even though MongoDB was not available")

if __name__ == "__main__":
    demonstrate_random_functionality()
'''
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Random script saved as: {random_filename}")

if __name__ == "__main__":
    main()