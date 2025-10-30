#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection
"""
import pymongo
import random
import string
from datetime import datetime


def generate_random_document():
    """Generate a random document to insert"""
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    document = {
        "id": random_id,
        "timestamp": datetime.utcnow(),
        "data": f"Sample data inserted at {datetime.now()}",
        "random_value": random.randint(1, 100),
        "status": "active"
    }
    return document


def insert_document():
    """Connect to MongoDB and insert a document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database and collection
        db = client["sample_database"]
        collection = db["sample_collection"]
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
    except Exception as e:
        print(f"An error occurred: {e}")


if __name__ == "__main__":
    insert_document()