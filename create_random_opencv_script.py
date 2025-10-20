import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def create_opencv_script():
    """Create the OpenCV script content"""
    opencv_code = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename_ext():
    """Generate a random filename with .jpg extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.jpg"

# Load an image (using a sample image or creating a simple one if none exists)
sample_image_path = "sample_image.jpg"

# Create a simple test image if sample doesn't exist
if not os.path.exists(sample_image_path):
    # Create a simple colored image for demonstration
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]  # Orange background
    
    # Add some shapes to make it more interesting
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the test image
    cv2.imwrite(sample_image_path, img)
    print(f"Created sample image: {sample_image_path}")

# Load the image
image = cv2.imread(sample_image_path)

if image is None:
    print("Error: Could not load image")
    exit()

# Display the image
cv2.imshow('Loaded Image', image)
print("Displaying image. Press any key to continue...")
cv2.waitKey(0)  # Wait for a key press
cv2.destroyAllWindows()  # Close the window

# Generate a random filename for saving
random_filename = generate_random_filename_ext()

# Save the image with the random filename
success = cv2.imwrite(random_filename, image)

if success:
    print(f"Image saved as: {random_filename}")
else:
    print("Error: Could not save image")
'''
    return opencv_code

def main():
    # Generate a random filename for the Python script
    random_script_name = generate_random_filename()
    
    # Get the OpenCV script content
    opencv_script_content = create_opencv_script()
    
    # Write the OpenCV script to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(opencv_script_content)
    
    print(f"OpenCV script saved as: {random_script_name}")
    print("The script will load and display an image, then save it with a random name.")

if __name__ == "__main__":
    main()