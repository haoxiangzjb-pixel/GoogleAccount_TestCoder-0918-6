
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
