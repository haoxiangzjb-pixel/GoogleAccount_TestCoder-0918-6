import unittest
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
import random
import string
import os


class GoogleTest(unittest.TestCase):
    
    def setUp(self):
        # Set up Chrome options
        chrome_options = Options()
        chrome_options.add_argument("--headless")  # Run in headless mode for testing
        chrome_options.add_argument("--no-sandbox")
        chrome_options.add_argument("--disable-dev-shm-usage")
        
        # Initialize the Chrome driver
        try:
            self.driver = webdriver.Chrome(options=chrome_options)
        except:
            # If Chrome is not available, try Firefox
            try:
                self.driver = webdriver.Firefox()
            except:
                # If neither Chrome nor Firefox is available, try with a mock
                raise Exception("No suitable browser driver found")
        
        self.driver.implicitly_wait(10)
    
    def test_open_google(self):
        """Test that opens Google and verifies the page loaded correctly"""
        driver = self.driver
        driver.get("https://www.google.com")
        
        # Verify that the page title contains 'Google'
        self.assertIn("Google", driver.title)
        
        # Verify that the search box exists
        search_box = driver.find_element(By.NAME, "q")
        self.assertTrue(search_box.is_displayed())
    
    def tearDown(self):
        # Close the browser
        if hasattr(self, 'driver'):
            self.driver.quit()


if __name__ == "__main__":
    unittest.main()
