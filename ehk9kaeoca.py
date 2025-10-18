import pymongo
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
        document = {'name': 'John Doe', 'age': 30, 'email': 'john.doe@example.com', 'city': 'New York', 'timestamp': datetime.datetime(2025, 10, 18, 14, 18, 58, 521567)}
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document()
