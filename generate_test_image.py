import cv2
import numpy as np

# Create a simple test image with a colored rectangle and text
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 255, 255]  # White background

# Draw a rectangle
cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle

# Add some text
cv2.putText(image, 'Test Image', (90, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 255), 2)

# Save the image
cv2.imwrite('test_image.jpg', image)
print("Test image created successfully!")