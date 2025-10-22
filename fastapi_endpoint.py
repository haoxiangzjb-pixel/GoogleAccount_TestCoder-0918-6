from fastapi import FastAPI
import uuid
import os

app = FastAPI()

@app.post("/data")
async def receive_post_data(item: dict):
    """
    Accepts a POST request with JSON data and saves it to a randomly named file
    """
    # Generate a random filename
    random_filename = f"post_data_{uuid.uuid4().hex}.json"
    
    # Save the received data to the randomly named file
    with open(random_filename, "w") as f:
        import json
        json.dump(item, f)
    
    return {
        "message": "Data received and saved successfully",
        "filename": random_filename,
        "received_data": item
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)