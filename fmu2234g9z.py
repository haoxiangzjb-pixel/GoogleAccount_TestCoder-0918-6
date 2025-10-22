import cv2
import numpy as np
import random
import string
import os

def load_and_display_image(image_path):
    """
    Load an image, display it, and save it with a random filename
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    print("Displaying image. Press any key to close the window and continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the display window
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random name
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved as: {output_filename}")
    else:
        print("Error: Could not save the image")

if __name__ == "__main__":
    # For demonstration, let's create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a simple colored image if the test image doesn't exist
    if not os.path.exists(test_image_path):
        test_img = np.zeros((300, 300, 3), dtype=np.uint8)
        test_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(test_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(test_img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(test_image_path, test_img)
        print(f"Created test image: {test_image_path}")
    
    # Process the image
    load_and_display_image(test_image_path)