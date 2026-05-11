#!/usr/bin/env python3
"""
Scrape page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup


def scrape_page_title(url: str) -> str | None:
    """
    Fetch the HTML content of a URL and extract the page title.

    Args:
        url: The URL to scrape.

    Returns:
        The page title as a string, or None if not found or on error.
    """
    try:
        response = requests.get(url, timeout=10)
        response.raise_for_status()
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None

    soup = BeautifulSoup(response.text, "html.parser")

    if soup.title and soup.title.string:
        return soup.title.string.strip()
    return None


if __name__ == "__main__":
    import sys

    if len(sys.argv) < 2:
        print("Usage: python curtkyzz.py <URL>")
        sys.exit(1)

    url = sys.argv[1]
    title = scrape_page_title(url)

    if title:
        print(f"Page Title: {title}")
    else:
        print("No title found.")
