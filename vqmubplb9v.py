import cv2
import numpy as np
import random
import string
import os

def main():
    # Find an image file in the current directory
    image_files = [f for f in os.listdir('.') if f.lower().endswith(('.png', '.jpg', '.jpeg', '.gif', '.bmp'))]
    
    if not image_files:
        print("No image files found. Creating a test image...")
        # Create a simple test image
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 255, 255]  # White background
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(img, 'Test Image', (90, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 255), 2)
        
        # Generate random image filename
        random_img_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
        cv2.imwrite(random_img_name, img)
        print(f'Created test image: {random_img_name}')
        image_path = random_img_name
    else:
        # Use the first image found
        image_path = image_files[0]
        print(f"Using existing image: {image_path}")

    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and then close the window
    print("Press any key on the image window to close it...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image again with a new random name
    new_random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    cv2.imwrite(new_random_name, image)
    print(f"Image saved as: {new_random_name}")

if __name__ == "__main__":
    main()