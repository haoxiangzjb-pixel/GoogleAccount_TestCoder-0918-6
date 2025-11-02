from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time
import random
import string

# Set up Chrome options (optional - for headless mode or other configurations)
chrome_options = Options()
# chrome_options.add_argument("--headless")  # Uncomment this line to run in headless mode

# Initialize the Chrome WebDriver
driver = webdriver.Chrome(options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    # Print the title of the page to confirm it loaded
    print(f"Page title: {driver.title}")
    
    # You can add more interactions here if needed
    
    print("Successfully opened Google!")
    
finally:
    # Close the browser
    driver.quit()
