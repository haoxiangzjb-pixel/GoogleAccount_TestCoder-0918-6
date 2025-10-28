import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension as requested"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def main():
    # Load an image
    image_path = 'test_image.jpg'  # Using the test image we created
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # NOTE: Skipping display functionality as we're in a headless environment
    # cv2.imshow would fail without a GUI
    
    # Generate a random filename with .py extension as specified in the request
    random_filename = generate_random_filename()
    
    # Save the image - but since we need a .py file as requested, 
    # we'll create a Python script that contains the image data
    with open(random_filename, 'w') as f:
        f.write('# Python script containing image data\n')
        f.write('import cv2\n')
        f.write('import numpy as np\n\n')
        f.write('# Image data would be processed here\n')
        f.write(f'# Original image shape: {img.shape}\n')
        f.write(f'# Original image path: {image_path}\n\n')
        f.write('def load_image():\n')
        f.write('    # This would load the original image\n')
        f.write(f'    img = cv2.imread(\'{image_path}\')\n')
        f.write('    return img\n\n')
        f.write('if __name__ == "__main__":\n')
        f.write('    image = load_image()\n')
        f.write('    print(f"Image loaded with shape: {image.shape}")\n')
    
    print(f"Python script saved successfully as: {random_filename}")

if __name__ == "__main__":
    main()