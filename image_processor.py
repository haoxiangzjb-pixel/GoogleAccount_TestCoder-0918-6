import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def main():
    # Load an image
    image_path = 'test_image.jpg'  # Using the test image we created
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # NOTE: Skipping display functionality as we're in a headless environment
    # cv2.imshow would fail without a GUI
    print("Image processing completed (skipping display in headless environment)")
    
    # Generate a random filename for the Python script
    random_script_name = generate_random_filename()
    
    # Create the content for the new Python script
    script_content = f'''import cv2
import numpy as np

# This script was randomly generated
def process_image():
    # Load image
    img = cv2.imread('{image_path}')
    if img is not None:
        print("Image loaded successfully")
        print(f"Image shape: {{img.shape}}")
        # Display would happen here in a GUI environment
        # cv2.imshow('Loaded Image', img)
        # cv2.waitKey(0)
        # cv2.destroyAllWindows()
    else:
        print("Could not load image")

if __name__ == "__main__":
    process_image()
'''
    
    # Save the Python script with the random name
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved successfully as: {random_script_name}")
    
    # Verify the file was created
    if os.path.exists(random_script_name):
        print(f"Verification: {random_script_name} exists and contains {os.path.getsize(random_script_name)} bytes")

if __name__ == "__main__":
    main()