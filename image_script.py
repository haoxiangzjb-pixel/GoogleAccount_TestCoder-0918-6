import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string
import matplotlib
matplotlib.use('Agg')  # Use non-interactive backend
import matplotlib.pyplot as plt

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Generate a random filename for the script
    random_script_name = generate_random_filename()
    
    # Create a simple test image
    test_image = np.zeros((300, 300, 3), dtype=np.uint8)
    test_image[:] = [255, 100, 100]  # Blue color background
    cv2.rectangle(test_image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
    cv2.putText(test_image, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
    
    # Display the image using matplotlib (save to file in headless environments)
    plt.figure(figsize=(8, 6))
    plt.imshow(cv2.cvtColor(test_image, cv2.COLOR_BGR2RGB))  # Convert BGR to RGB for matplotlib
    plt.title('Test Image')
    plt.axis('off')  # Turn off axis
    plt.savefig('displayed_image.png')  # Save the plot instead of showing it
    plt.close()  # Close the figure to free memory
    print("Image displayed and saved successfully!")
    
    # Save the image as well
    cv2.imwrite('test_output_image.jpg', test_image)
    
    # Now let's save this script with a random name
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to a new file with random name
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Original script executed successfully!")
    print(f"A copy of this script has been saved with the random name: {random_script_name}")
    print(f"The test image has been saved as: test_output_image.jpg")

if __name__ == "__main__":
    main()