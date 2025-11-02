import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save a copy of this script
    with a randomly generated name.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save this script with a random filename
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save a copy of this script
    with a randomly generated name.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save this script with a random filename
    print("Image processing complete!")

if __name__ == "__main__":
    # You can change this path to any image file you have
    image_path = "sample_image.jpg"  # Default path, you should replace with actual image
    load_and_display_image(image_path)
'''
    
    # Generate a random filename and save the script
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random filename: {random_filename}")

if __name__ == "__main__":
    # For demonstration purposes, we'll create a sample image first
    # In practice, you would replace this with the path to your actual image
    sample_img = np.random.randint(0, 255, (300, 300, 3), dtype=np.uint8)
    cv2.imwrite("sample_image.jpg", sample_img)
    
    # Load and display the sample image
    image_path = "sample_image.jpg"
    load_and_display_image(image_path)