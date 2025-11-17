import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def create_image_processing_script():
    """Create a Python script that loads, displays, and saves an image."""
    
    # The content of the image processing script
    script_content = '''import cv2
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
'''

    # Generate a random name for the Python script
    random_script_name = generate_random_filename('.py')
    
    # Write the script content to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Created image processing script: {random_script_name}")
    return random_script_name

if __name__ == "__main__":
    script_name = create_image_processing_script()
    
    # Optionally run the generated script
    import subprocess
    print(f"Running the generated script: {script_name}")
    result = subprocess.run(['python', script_name], capture_output=True, text=True)
    
    if result.stdout:
        print("Script output:", result.stdout)
    if result.stderr:
        print("Script errors:", result.stderr)