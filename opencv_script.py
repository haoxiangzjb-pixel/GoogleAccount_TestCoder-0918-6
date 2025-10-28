import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.jpg"

def main():
    # Load an image
    image_path = 'test_image.jpg'  # Using the test image we created
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # Display the image
    cv2.imshow('Original Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the display window
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print(f"Failed to save image as: {random_filename}")

if __name__ == "__main__":
    main()