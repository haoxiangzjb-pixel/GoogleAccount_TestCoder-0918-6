#!/usr/bin/env python3
"""
Script to scrape page titles from URLs using BeautifulSoup.
"""

import sys
import requests
from bs4 import BeautifulSoup


def scrape_title(url: str) -> str | None:
    """
    Fetch a URL and extract the page title.

    Args:
        url: The URL to scrape.

    Returns:
        The page title as a string, or None if not found or on error.
    """
    try:
        response = requests.get(url, timeout=10)
        response.raise_for_status()
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}", file=sys.stderr)
        return None

    soup = BeautifulSoup(response.text, "html.parser")

    if soup.title and soup.title.string:
        return soup.title.string.strip()
    return None


def main():
    if len(sys.argv) < 2:
        print("Usage: python script.py <URL> [URL ...]", file=sys.stderr)
        sys.exit(1)

    for url in sys.argv[1:]:
        title = scrape_title(url)
        if title:
            print(f"{url}: {title}")
        else:
            print(f"{url}: No title found or error occurred.")


if __name__ == "__main__":
    main()
