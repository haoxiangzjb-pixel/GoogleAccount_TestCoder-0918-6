from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options

def test_open_google():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument('--headless')
    chrome_options.add_argument('--no-sandbox')
    chrome_options.add_argument('--disable-dev-shm-usage')
    
    # Initialize the driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get('https://www.google.com')
        
        # Verify the page title
        assert 'Google' in driver.title
        print(f'Successfully opened Google. Page title: {driver.title}')
        
        # Save a screenshot as verification
        driver.save_screenshot('google_screenshot.png')
        print('Screenshot saved as google_screenshot.png')
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == '__main__':
    test_open_google()
