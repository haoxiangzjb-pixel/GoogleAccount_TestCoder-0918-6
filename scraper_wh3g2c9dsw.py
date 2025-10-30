#!/usr/bin/env python3
"""
Web Page Title Scraper
This script scrapes titles from web pages using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import csv
import time
from urllib.parse import urljoin, urlparse
import random

def scrape_page_title(url):
    """
    Scrape the title from a single web page.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or None if not found
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple web pages.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        list: List of tuples (url, title)
    """
    results = []
    
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        if title:
            results.append((url, title))
        
        # Be respectful and don't overload servers
        time.sleep(random.uniform(0.5, 1.5))
    
    return results

def save_to_csv(data, filename="scraped_titles.csv"):
    """
    Save scraped data to a CSV file.
    
    Args:
        data (list): List of tuples (url, title)
        filename (str): Output filename
    """
    with open(filename, 'w', newline='', encoding='utf-8') as csvfile:
        writer = csv.writer(csvfile)
        writer.writerow(['URL', 'Title'])  # Header
        writer.writerows(data)
    
    print(f"Data saved to {filename}")

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",
        "https://httpbin.org/robots.txt",  # This will likely not have a title
    ]
    
    print("Starting web page title scraping...")
    results = scrape_multiple_pages(urls)
    
    if results:
        print("\nScraping completed. Results:")
        for url, title in results:
            print(f"URL: {url}")
            print(f"Title: {title}\n")
        
        # Save results to CSV
        save_to_csv(results)
    else:
        print("No titles were scraped successfully.")

if __name__ == "__main__":
    main()