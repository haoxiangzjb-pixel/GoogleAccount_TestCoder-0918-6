import cv2
import numpy as np
import random
import string
import os

def load_display_save_image():
    # Find a JPG image in the workspace to work with
    image_files = [f for f in os.listdir('/workspace') if f.lower().endswith(('.jpg', '.jpeg', '.png'))]
    
    if not image_files:
        print("No image files found in workspace")
        return
    
    # Use the first image found
    image_filename = image_files[0]
    image_path = os.path.join('/workspace', image_filename)
    
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Could not load image: {image_path}")
        return
    
    print(f"Loaded image: {image_filename}")
    print(f"Image shape: {image.shape}")
    
    # In headless environments, we'll skip the display and just inform the user
    print("Image loaded successfully. (Skipping display in headless environment)")
    print(f"Image shape: {image.shape}")
    
    # Generate a random filename for saving
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    output_path = os.path.join('/workspace', output_filename)
    
    # Save the image
    success = cv2.imwrite(output_path, image)
    
    if success:
        print(f"Image saved as: {output_filename}")
    else:
        print("Failed to save image")

if __name__ == "__main__":
    load_display_save_image()