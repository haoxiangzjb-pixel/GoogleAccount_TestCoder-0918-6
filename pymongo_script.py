import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_sample_document():
    """Create a sample document that would be inserted"""
    sample_document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "city": "New York",
        "timestamp": datetime.utcnow()
    }
    return sample_document

if __name__ == "__main__":
    # Create a sample document
    sample_doc = create_sample_document()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the script content that would insert a document using PyMongo
    script_content = f'''import pymongo
from datetime import datetime

def insert_document():
    """Function to insert a document into MongoDB using PyMongo"""
    try:
        # Connect to MongoDB (assuming local instance)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access a database
        db = client["sample_db"]
        
        # Create or access a collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        document = {sample_doc!r}
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {{result.inserted_id}}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {{e}}")

if __name__ == "__main__":
    insert_document()
'''
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"PyMongo script with document insertion functionality saved to: {random_filename}")
    print("The script contains a function that would insert a document when executed with MongoDB running.")