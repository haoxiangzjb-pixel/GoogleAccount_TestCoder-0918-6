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
            
            print(f"Title for {url}: {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def generate_random_filename(extension='.py'):
    """
    Generate a random filename with the specified extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_string}{extension}"

def save_titles_to_file(titles, filename):
    """
    Save the scraped titles to a file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped Page Titles\n\n")
        f.write("page_titles = [\n")
        for title_data in titles:
            f.write(f"    {{'url': '{title_data['url']}', 'title': '{title_data['title']}'}},\n")
        f.write("]\n")
    
    print(f"Titles saved to {filename}")

if __name__ == "__main__":
    # Example usage
    urls = [
        'https://example.com',
        'https://httpbin.org/html',
        'github.com'  # Will have https:// added automatically
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_page_titles(urls)
    
    # Generate a random filename
    random_filename = generate_random_filename('.py')
    
    # Save results to the randomly named file
    save_titles_to_file(titles, random_filename)
    
    print(f"Script saved as: {random_filename}")