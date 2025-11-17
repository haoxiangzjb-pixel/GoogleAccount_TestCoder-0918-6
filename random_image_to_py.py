import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def load_display_save_image_as_py(image_path):
    """
    Load an image, display it (if possible), and save it to a randomly named .py file.
    
    Args:
        image_path (str): Path to the input image
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Loaded image with shape: {img.shape}")
    
    # Check if we're in a headless environment before attempting to display
    import os
    if os.environ.get('DISPLAY') is None and 'SSH_CONNECTION' not in os.environ:
        # Skip GUI display in headless environment
        print("Running in headless environment, skipping image display...")
    else:
        # Try to display the image if GUI is available
        try:
            # Display the image
            cv2.imshow('Loaded Image', img)
            
            # Wait for a key press
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image displayed successfully")
        except cv2.error as e:
            print(f"Could not display image in GUI (this may be due to running in a headless environment): {e}")
    
    # Generate a random filename for saving with .py extension
    random_filename = generate_random_filename('.py')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save the image")

# Example usage
if __name__ == "__main__":
    # For demonstration, we'll create a simple image if no input image is provided
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue color background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the sample image temporarily
    temp_image_path = "temp_sample_image.jpg"
    cv2.imwrite(temp_image_path, sample_img)
    
    # Process the sample image
    load_display_save_image_as_py(temp_image_path)
    
    # Clean up the temporary image
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)