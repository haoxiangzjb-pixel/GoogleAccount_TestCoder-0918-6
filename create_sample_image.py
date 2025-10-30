from PIL import Image, ImageDraw
import random
import string

# Create a sample image
width, height = 300, 200
image = Image.new('RGB', (width, height), color='blue')
draw = ImageDraw.Draw(image)

# Draw a circle
draw.ellipse([100, 50, 200, 150], fill='red')

# Draw text
try:
    from PIL import ImageFont
    font = ImageFont.load_default()
    draw.text((75, 90), "Sample Image", fill='white')
except:
    # If font loading fails, just draw a rectangle instead of text
    draw.rectangle([75, 90, 225, 110], fill='white')

# Generate random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
image.save(f'/workspace/{random_name}')

print(f"Created sample image: {random_name}")