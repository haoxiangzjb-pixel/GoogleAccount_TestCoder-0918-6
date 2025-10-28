#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script uses BeautifulSoup to scrape page titles from a given URL.
"""

import requests
from bs4 import BeautifulSoup
import csv
import argparse
import time
from urllib.parse import urljoin, urlparse


def scrape_page_title(url):
    """
    Scrape the title of a single webpage
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or an error message
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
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
        list: List of dictionaries containing URL and title
    """
    results = []
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        results.append({"url": url, "title": title})
        
        # Be respectful and don't overload the server
        time.sleep(1)
        
    return results


def save_to_csv(data, filename):
    """
    Save scraped data to a CSV file
    
    Args:
        data (list): List of dictionaries containing URL and title
        filename (str): Output filename
    """
    with open(filename, 'w', newline='', encoding='utf-8') as csvfile:
        fieldnames = ['url', 'title']
        writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
        
        writer.writeheader()
        for row in data:
            writer.writerow(row)


def main():
    parser = argparse.ArgumentParser(description="Scrape page titles from URLs using BeautifulSoup")
    parser.add_argument("urls", nargs="+", help="URLs to scrape")
    parser.add_argument("--output", "-o", default="scraped_titles.csv", help="Output CSV filename")
    
    args = parser.parse_args()
    
    print("Starting to scrape page titles...")
    results = scrape_multiple_pages(args.urls)
    
    save_to_csv(results, args.output)
    print(f"Scraping completed! Results saved to {args.output}")
    
    # Print results to console as well
    for result in results:
        print(f"URL: {result['url']}")
        print(f"Title: {result['title']}")
        print("-" * 50)


if __name__ == "__main__":
    main()