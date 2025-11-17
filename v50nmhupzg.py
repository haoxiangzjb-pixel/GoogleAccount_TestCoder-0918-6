import cv2
import numpy as np
import os

def process_image():
    """Load, display, and save an image."""
    # Create a sample image
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue color background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
    
    print(f"Created image with shape: {sample_img.shape}")
    
    # Check if we're in a headless environment before attempting to display
    if os.environ.get('DISPLAY') is None and 'SSH_CONNECTION' not in os.environ:
        # Skip GUI display in headless environment
        print("Running in headless environment, skipping image display...")
    else:
        # Try to display the image if GUI is available
        try:
            # Display the image
            cv2.imshow('Generated Image', sample_img)
            
            # Wait for a key press
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image displayed successfully")
        except cv2.error as e:
            print(f"Could not display image in GUI (this may be due to running in a headless environment): {e}")
    
    # Save the image with a random filename
    import random
    import string
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    image_filename = random_name + '.jpg'
    
    success = cv2.imwrite(image_filename, sample_img)
    
    if success:
        print(f"Image saved successfully as: {image_filename}")
    else:
        print("Error: Could not save the image")

if __name__ == "__main__":
    process_image()
