import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def load_image_and_save_random_file():
    """
    Load an image using OpenCV, simulate displaying it (without actual display),
    and save a copy of this script with a randomly generated name.
    """
    # Create a sample image since we can't display in this environment
    sample_img = np.random.randint(0, 255, (300, 300, 3), dtype=np.uint8)
    cv2.imwrite("sample_image.jpg", sample_img)
    
    # Load the image
    img = cv2.imread("sample_image.jpg")
    
    if img is None:
        print(f"Error: Could not load image")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # Since we can't display in headless environment, we'll simulate the display
    print("Simulating image display...")
    print("Press any key on the image window to continue... (simulated)")
    
    # Define the content of the script to save with random name
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def load_image_and_save_random_file():
    """
    Load an image using OpenCV, simulate displaying it (without actual display),
    and save a copy of this script with a randomly generated name.
    """
    # Create a sample image since we can't display in this environment
    sample_img = np.random.randint(0, 255, (300, 300, 3), dtype=np.uint8)
    cv2.imwrite("sample_image.jpg", sample_img)
    
    # Load the image
    img = cv2.imread("sample_image.jpg")
    
    if img is None:
        print(f"Error: Could not load image")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # Since we can't display in headless environment, we'll simulate the display
    print("Simulating image display...")
    print("Press any key on the image window to continue... (simulated)")
    
    print("Image processing complete!")

if __name__ == "__main__":
    load_image_and_save_random_file()
'''

    # Generate a random filename and save the script
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random filename: {random_filename}")

if __name__ == "__main__":
    load_image_and_save_random_file()