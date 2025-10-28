import cv2
import numpy as np

# This script was randomly generated
def process_image():
    # Load image
    img = cv2.imread('test_image.jpg')
    if img is not None:
        print("Image loaded successfully")
        print(f"Image shape: {img.shape}")
        # Display would happen here in a GUI environment
        # cv2.imshow('Loaded Image', img)
        # cv2.waitKey(0)
        # cv2.destroyAllWindows()
    else:
        print("Could not load image")

if __name__ == "__main__":
    process_image()
