import requests

def call_api(url, method='GET', params=None, data=None, headers=None):
    """
    Call a REST API using the requests library.
    
    Args:
        url (str): The API endpoint URL
        method (str): HTTP method (GET, POST, PUT, DELETE, etc.)
        params (dict): Optional query parameters
        data (dict): Optional request body data
        headers (dict): Optional HTTP headers
    
    Returns:
        dict: JSON response from the API
    """
    try:
        response = requests.request(
            method=method,
            url=url,
            params=params,
            json=data,
            headers=headers,
            timeout=30
        )
        response.raise_for_status()
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"API request failed: {e}")
        raise

if __name__ == "__main__":
    # Example usage with JSONPlaceholder API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    result = call_api(api_url)
    print("API Response:")
    print(result)
