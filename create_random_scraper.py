import requests
from bs4 import BeautifulSoup
import random
import string
import os

def generate_random_filename(extension=".py"):
    """
    Generate a random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def create_scraper_script():
    """
    Create a Python script using BeautifulSoup to scrape page titles
    and save it with a random filename
    """
    # Generate random filename
    random_filename = generate_random_filename(".py")
    
    # Content for the scraper script
    scraper_content = '''import requests
from bs4 import BeautifulSoup

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
            
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"Scraped: {url} -> {title}")
        
        except Exception as e:
            print(f"Error scraping {url}: {str(e)}")
            titles.append({
                'url': url,
                'title': f"Error: {str(e)}"
            })
    
    return titles

if __name__ == "__main__":
    # Example URLs to scrape
    urls = [
        "https://example.com",
        "https://httpbin.org/html"
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_page_titles(urls)
    print("Scraping completed!")
    for item in titles:
        print(f"URL: {item['url']}, Title: {item['title']}")
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(scraper_content)
    
    print(f"Created scraper script: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_scraper_script()
    print(f"Successfully created {created_file} with BeautifulSoup scraping functionality")