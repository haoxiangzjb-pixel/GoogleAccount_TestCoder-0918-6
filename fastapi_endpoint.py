from fastapi import FastAPI
import uuid
import os

app = FastAPI()

@app.post("/data")
async def receive_post_data(item: dict):
    """
    Accepts a POST request with JSON data and saves it to a randomly named .py file
    """
    # Generate a random filename
    random_filename = f"random_file_{uuid.uuid4().hex[:8]}.py"
    
    # Save the received data as a Python file
    with open(random_filename, "w") as f:
        f.write(f"# This file was randomly generated\n")
        f.write(f"# Data received: {item}\n")
        f.write("print('This is a randomly named Python file')\n")
    
    return {
        "message": f"POST request received and saved to {random_filename}",
        "received_data": item,
        "saved_file": random_filename
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)