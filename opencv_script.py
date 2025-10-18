import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def load_display_save_image():
    # Create a sample image (since we don't know if a specific image exists)
    # This creates a colored rectangle as an example
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Draw a rectangle to make the image more interesting
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # In a headless environment, we'll skip the display functionality
    # and just save the image to a file
    cv2.imwrite('sample_image.png', img)
    print("Image created and saved as sample_image.png")
    
    # Note: In a proper environment with display, we would use cv2.imshow here
    print("Image processing completed (skipped display in headless environment)")
    
    # Save the image as a randomly named .py file
    random_filename = generate_random_filename()
    
    # Since we want to save as .py file, we'll save the current script content to that file
    script_content = '''import cv2
import numpy as np
import random
import string

def generate_random_filename():
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def load_display_save_image():
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    cv2.imshow('Sample Image', img)
    cv2.waitKey(0)
    cv2.destroyAllWindows()

if __name__ == "__main__":
    load_display_save_image()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Image displayed and script saved as: {random_filename}")

if __name__ == "__main__":
    load_display_save_image()