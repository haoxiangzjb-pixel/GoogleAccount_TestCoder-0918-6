from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

def test_open_google():
    # Set up Chrome options (headless mode)
    chrome_options = Options()
    chrome_options.add_argument("--headless")
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    driver = None
    try:
        # Initialize the Chrome WebDriver
        driver = webdriver.Chrome(options=chrome_options)
        
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify the page title contains "Google"
        assert "Google" in driver.title, f"Expected 'Google' in title, got: {driver.title}"
        
        print(f"Successfully opened Google! Page title: {driver.title}")
        
    except Exception as e:
        print(f"Test failed with error: {e}")
        raise
    finally:
        if driver:
            driver.quit()

if __name__ == "__main__":
    test_open_google()
