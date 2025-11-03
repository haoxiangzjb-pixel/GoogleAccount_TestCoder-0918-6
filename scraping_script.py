import requests
from bs4 import BeautifulSoup
import random
import string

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
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
                titles.append({'url': url, 'title': title})
            else:
                titles.append({'url': url, 'title': 'No title found'})
                
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({'url': url, 'title': f'Error: {e}'})
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({'url': url, 'title': f'Error: {e}'})
    
    return titles

def generate_random_filename(extension='.py'):
    """
    Generate a random filename with the given extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def main():
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page with HTML
        'https://example.com',
    ]
    
    print("Scraping page titles...")
    results = scrape_page_titles(urls)
    
    print("\nScraped titles:")
    for item in results:
        print(f"URL: {item['url']}")
        print(f"Title: {item['title']}\n")
    
    # Generate a random filename
    random_filename = generate_random_filename('.py')
    print(f"Saving this script to: {random_filename}")
    
    # Save this script to the randomly named file
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script successfully saved as {random_filename}")

if __name__ == "__main__":
    main()