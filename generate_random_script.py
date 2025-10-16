import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext=".jpg"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{ext}"

def load_display_save_image(image_path):
    """
    Load an image and save it with a random name.
    (Display functionality is skipped in headless environments)
    
    Args:
        image_path (str): Path to the input image
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Loaded image with shape: {img.shape}")
    
    # In a headless environment, we skip the display functionality
    print("Display functionality skipped in headless environment")
    
    # Generate a random filename
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Error: Could not save image")

def generate_random_script():
    """Generate the OpenCV script with a random filename."""
    # Get the content of this script
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext=".jpg"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{ext}"

def load_display_save_image(image_path):
    """
    Load an image and save it with a random name.
    (Display functionality is skipped in headless environments)
    
    Args:
        image_path (str): Path to the input image
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Loaded image with shape: {img.shape}")
    
    # In a headless environment, we skip the display functionality
    print("Display functionality skipped in headless environment")
    
    # Generate a random filename
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Error: Could not save image")

if __name__ == "__main__":
    # For demonstration, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a sample colorful image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:, :100] = [255, 0, 0]      # Blue region
        sample_img[:, 100:200] = [0, 255, 0]   # Green region
        sample_img[:, 200:] = [0, 0, 255]      # Red region
        
        cv2.imwrite(test_image_path, sample_img)
        print(f"Created test image: {test_image_path}")
    
    # Process the image
    load_display_save_image(test_image_path)'''
    
    # Generate a random Python filename
    random_script_name = generate_random_filename(".py")
    
    # Write the script content to the new file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Random Python script created: {random_script_name}")
    
    # Run the newly created script
    os.system(f"python {random_script_name}")

if __name__ == "__main__":
    generate_random_script()