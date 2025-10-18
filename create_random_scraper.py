#!/usr/bin/env python3
"""
Script to create a Python web scraper with a random filename
"""

import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def create_scraper_script(filename):
    """Create the web scraper script with BeautifulSoup"""
    scraper_code = '''#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urljoin, urlparse

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add protocol if missing
        if not url.startswith(('http://', 'https://')):
            url = 'https://' + url
        
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary with URLs as keys and titles as values
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\\n")
    
    return results

if __name__ == "__main__":
    # Example usage
    urls = [
        "https://www.python.org",
        "https://www.github.com",
        "https://www.stackoverflow.com"
    ]
    
    print("Web Page Title Scraper")
    print("="*50)
    
    results = scrape_multiple_pages(urls)
    
    print("\\nSummary of Results:")
    print("-" * 30)
    for url, title in results.items():
        print(f"{url}: {title}")
'''

    with open(filename, 'w') as f:
        f.write(scraper_code)
    
    print(f"Created web scraper script: {filename}")
    return filename

if __name__ == "__main__":
    random_filename = generate_random_filename(".py")
    created_file = create_scraper_script(random_filename)
    print(f"Successfully created {created_file} with web scraping functionality using BeautifulSoup")