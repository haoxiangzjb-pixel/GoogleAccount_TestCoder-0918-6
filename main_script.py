import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.jpg"

# Load an image from file
image_path = 'test_image.jpg'
image = cv2.imread(image_path)

# Check if image is loaded successfully
if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    print(f"Image loaded successfully with shape: {image.shape}")

    # Display basic information about the image instead of showing it in a window
    # (since we're in a headless environment)
    height, width, channels = image.shape
    print(f"Image information:")
    print(f"  Width: {width} pixels")
    print(f"  Height: {height} pixels")
    print(f"  Channels: {channels}")
    print(f"  Data type: {image.dtype}")
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename()
    cv2.imwrite(random_filename, image)
    print(f"Image saved as: {random_filename}")