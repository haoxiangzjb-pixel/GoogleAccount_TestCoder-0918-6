import os
import uuid
from pathlib import Path

# FastAPI endpoint code
fastapi_code = '''from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

@app.post("/items/")
async def create_item(item: Item):
    """
    POST endpoint that accepts item data and returns the saved item with an ID
    """
    item_id = str(uuid.uuid4())
    return {
        "id": item_id,
        "name": item.name,
        "description": item.description,
        "price": item.price,
        "tax": item.tax
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
'''

# Generate a random filename
random_filename = f"fastapi_endpoint_{uuid.uuid4().hex[:8]}.py"
file_path = Path("/workspace") / random_filename

# Write the code to the randomly named file
with open(file_path, 'w') as f:
    f.write(fastapi_code)

print(f"FastAPI endpoint saved to: {file_path}")