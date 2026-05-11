#!/usr/bin/env python3
"""
REST API Client using Requests library
This script demonstrates how to call a REST API and handle responses.
"""

import requests
import json


def call_api(url, method="GET", params=None, data=None, headers=None):
    """
    Make a REST API call using the requests library.
    
    Args:
        url (str): The API endpoint URL
        method (str): HTTP method (GET, POST, PUT, DELETE, etc.)
        params (dict, optional): Query parameters for the request
        data (dict, optional): Request body data (for POST/PUT)
        headers (dict, optional): Custom headers for the request
    
    Returns:
        dict: Parsed JSON response or error message
    """
    try:
        # Make the request based on the specified method
        response = requests.request(
            method=method.upper(),
            url=url,
            params=params,
            json=data,
            headers=headers,
            timeout=30
        )
        
        # Raise an exception for HTTP errors
        response.raise_for_status()
        
        # Try to parse the response as JSON
        try:
            return response.json()
        except json.JSONDecodeError:
            return {"text": response.text}
            
    except requests.exceptions.HTTPError as e:
        return {"error": f"HTTP Error: {e}", "status_code": e.response.status_code}
    except requests.exceptions.ConnectionError as e:
        return {"error": f"Connection Error: {e}"}
    except requests.exceptions.Timeout as e:
        return {"error": f"Timeout Error: {e}"}
    except requests.exceptions.RequestException as e:
        return {"error": f"Request Exception: {e}"}


def main():
    """Example usage of the API client."""
    
    # Example 1: GET request to JSONPlaceholder API
    print("=== Example 1: GET Request ===")
    url = "https://jsonplaceholder.typicode.com/posts/1"
    result = call_api(url, method="GET")
    print(f"URL: {url}")
    print(f"Response: {json.dumps(result, indent=2)}")
    print()
    
    # Example 2: GET request with query parameters
    print("=== Example 2: GET with Query Parameters ===")
    url = "https://jsonplaceholder.typicode.com/posts"
    params = {"userId": 1, "_limit": 2}
    result = call_api(url, method="GET", params=params)
    print(f"URL: {url}?userId=1&_limit=2")
    print(f"Response: {json.dumps(result, indent=2)}")
    print()
    
    # Example 3: POST request
    print("=== Example 3: POST Request ===")
    url = "https://jsonplaceholder.typicode.com/posts"
    data = {
        "title": "My New Post",
        "body": "This is the content of my post.",
        "userId": 1
    }
    headers = {"Content-Type": "application/json"}
    result = call_api(url, method="POST", data=data, headers=headers)
    print(f"URL: {url}")
    print(f"Data: {data}")
    print(f"Response: {json.dumps(result, indent=2)}")
    print()


if __name__ == "__main__":
    main()
