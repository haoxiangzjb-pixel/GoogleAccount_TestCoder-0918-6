import requests

# Example REST API call to fetch JSON data
url = "https://jsonplaceholder.typicode.com/posts/1"

try:
    response = requests.get(url)
    response.raise_for_status()  # Raise an exception for bad status codes
    
    # Print the JSON response
    data = response.json()
    print('Status Code:', response.status_code)
    print('Response Data:')
    print(data)
    
except requests.exceptions.RequestException as e:
    print(f'Error fetching data: {e}')
