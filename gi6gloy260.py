import cv2
import numpy as np

# Load and display an image
def load_and_display_image(image_path=None):
    if image_path:
        # Load image from file
        image = cv2.imread(image_path)
        if image is None:
            print(f"Could not load image from {image_path}")
            return
        print(f"Loaded image with shape: {image.shape}")
    else:
        # Create a sample image
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 50]  # Blue tinted image
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.putText(image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        print("Created sample image")

    # Display the image (this would fail in headless environments)
    try:
        cv2.imshow('Image', image)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error:
        print("Could not display image (running in headless environment)")

if __name__ == "__main__":
    load_and_display_image()
