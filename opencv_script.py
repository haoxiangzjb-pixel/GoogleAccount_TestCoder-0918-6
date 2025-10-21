import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save this script with a random name.
    """
    # Try to load a sample image - if it doesn't exist, we'll create a blank one
    if os.path.exists(image_path):
        image = cv2.imread(image_path)
        if image is None:
            print(f"Could not load image from {image_path}. Creating a sample image instead.")
            image = np.zeros((300, 300, 3), dtype=np.uint8)
            cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
            cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    else:
        print(f"Image file {image_path} does not exist. Creating a sample image.")
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

    # Generate a random filename and save this script
    random_filename = generate_random_filename(".py")
    
    # Read the current script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Try to load a sample image, or create one if it doesn't exist
    load_and_display_image("sample_image.jpg")  # This can be any image path