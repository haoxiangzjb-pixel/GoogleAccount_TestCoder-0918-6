
import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Create or connect to a database
db = client['sample_database']

# Create or connect to a collection
collection = db['sample_collection']

# Create a document to insert
document = {
    "name": "John Doe",
    "email": "john.doe@example.com",
    "age": 30,
    "city": "New York",
    "random_id": "{}".format(random.randint(1000, 9999))
}

# Insert the document into the collection
result = collection.insert_one(document)

print(f"Document inserted with ID: {{result.inserted_id}}")

# Verify the insertion by finding the document
found_document = collection.find_one({"_id": result.inserted_id})
print("Inserted document:", found_document)

# Close the connection
client.close()
