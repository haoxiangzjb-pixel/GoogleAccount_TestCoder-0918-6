from fastapi import FastAPI
import uuid
import json

app = FastAPI()

@app.post("/submit")
async def handle_post_request(data: dict):
    """
    A FastAPI endpoint that accepts POST requests and saves data to a randomly named file
    """
    # Generate a random filename
    random_file_name = f"request_{uuid.uuid4().hex}.txt"
    
    # Save the request data to the randomly named file
    with open(random_file_name, 'w') as file:
        file.write(f"POST Request Data:\n")
        file.write(json.dumps(data, indent=2))
    
    return {
        "status": "success",
        "random_file_name": random_file_name,
        "received_data": data
    }

# To run: uvicorn 7utdzgsgk0:app --reload