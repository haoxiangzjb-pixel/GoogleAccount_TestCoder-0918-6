import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test():
    """Create the Selenium test content"""
    test_content = '''from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

# Initialize the Chrome driver
options = Options()
options.add_argument("--headless")  # Run in headless mode (optional)
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service, options=options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(2)
    
    # Verify that we're on the Google page
    assert "Google" in driver.title
    
    print("Successfully opened Google and verified the page title")
    
finally:
    # Close the browser
    driver.quit()
'''
    return test_content

def main():
    # Create the Selenium test content
    test_content = create_selenium_test()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the test to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(test_content)
    
    print(f"Selenium test saved to: {random_filename}")
    
    # Optionally run the test to verify it works
    print("Running the test...")
    exec(test_content)

if __name__ == "__main__":
    main()