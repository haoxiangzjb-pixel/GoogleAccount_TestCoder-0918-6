import cv2
import random
import string

def main():
    # Load an image (replace 'image.jpg' with your image path)
    image_path = 'image.jpg'
    
    # Try to load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from '{image_path}'")
        print("Please ensure the image file exists in the current directory.")
        return
    
    # Display the image
    window_name = 'Image Display'
    cv2.imshow(window_name, image)
    
    print(f"Image loaded successfully!")
    print(f"Image shape: {image.shape}")
    print("Press any key to close the window...")
    
    # Wait for a key press and then close the window
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image to a new file
    output_path = 'output_image.jpg'
    cv2.imwrite(output_path, image)
    print(f"Image saved to '{output_path}'")

if __name__ == "__main__":
    main()
