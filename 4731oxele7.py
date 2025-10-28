from selenium import webdriver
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
