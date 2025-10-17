import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_display_save_image(image_path):
    """
    Load an image, display it if possible, and save this script with a random name.
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully. Dimensions: {img.shape}")
    
    # Check if we're in a headless environment before trying to display
    import os
    display_env = os.environ.get('DISPLAY')
    if display_env:
        # Try to display the image if we're in an environment that supports GUI
        try:
            cv2.imshow('Image', img)
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image displayed successfully")
        except cv2.error as e:
            print(f"Could not display image in GUI window: {e}")
            print("Image loaded successfully but not displayed")
    else:
        print("Running in headless environment - skipping image display")
    
    # Save this script with a random name
    random_filename = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # For demonstration purposes, we'll create a simple test image first
    # since we don't know what images are available in the workspace
    test_img = np.zeros((300, 300, 3), dtype=np.uint8)
    test_img[:] = [255, 100, 50]  # Blue tinted image
    cv2.rectangle(test_img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
    cv2.putText(test_img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the test image
    test_image_path = "test_image.png"
    cv2.imwrite(test_image_path, test_img)
    
    # Now run the main function with the test image
    load_display_save_image(test_image_path)