import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def selenium_test():
    # Set up Chrome options (optional - for headless mode or other configurations)
    chrome_options = Options()
    # chrome_options.add_argument("--headless")  # Uncomment to run in headless mode
    
    # Initialize the Chrome WebDriver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for a few seconds to see the page
        driver.implicitly_wait(5)
        
        print("Successfully opened Google!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
    
    finally:
        # Close the browser
        driver.quit()

# Create the Selenium test code as a string
selenium_code = """
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

def selenium_test():
    # Set up Chrome options (optional - for headless mode or other configurations)
    chrome_options = Options()
    # chrome_options.add_argument("--headless")  # Uncomment to run in headless mode
    
    # Initialize the Chrome WebDriver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for a few seconds to see the page
        driver.implicitly_wait(5)
        
        print("Successfully opened Google!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
    
    finally:
        # Close the browser
        driver.quit()

# Run the test
if __name__ == "__main__":
    selenium_test()
"""

# Generate a random filename
random_filename = create_random_filename()

# Write the selenium code to the randomly named file
with open(random_filename, 'w') as file:
    file.write(selenium_code)

print(f"Selenium test saved to: {random_filename}")

# Run the test
selenium_test()