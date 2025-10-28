#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API
"""

import requests
import json
import random
import string

def call_rest_api(url, headers=None, params=None):
    """
    Function to call a REST API using requests
    """
    try:
        print(f"Making GET request to: {url}")
        response = requests.get(url, headers=headers, params=params)
        
        # Check if request was successful
        response.raise_for_status()
        
        # Print status code
        print(f"Status Code: {response.status_code}")
        
        # Print response headers
        print("Response Headers:")
        for key, value in response.headers.items():
            print(f"  {key}: {value}")
        
        # Print response content
        print("\nResponse Content:")
        print(json.dumps(response.json(), indent=2))
        
        return response.json()
        
    except requests.exceptions.RequestException as e:
        print(f"Error making request: {e}")
        return None

def generate_random_filename():
    """Generate a random .py filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Example API to call (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    # Additional example with headers
    headers = {
        'User-Agent': 'Python API Client',
        'Accept': 'application/json'
    }
    
    # Call the API
    data = call_rest_api(api_url, headers=headers)
    
    if data:
        # Generate random filename
        random_filename = generate_random_filename()
        print(f"\nSaving API response to: {random_filename}")
        
        # Write the API response to a file
        with open(random_filename, 'w') as f:
            f.write("# API Response Data\n")
            f.write("api_response = ")
            f.write(json.dumps(data, indent=2))
            f.write("\n")
        
        print(f"Successfully saved to {random_filename}")
    
    # Also create another random .py file with this script itself
    script_random_filename = generate_random_filename()
    print(f"\nCreating a copy of this script as: {script_random_filename}")
    
    # Save this script to a randomly named file
    script_content = '''#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API
"""

import requests
import json
import random
import string

def call_rest_api(url, headers=None, params=None):
    """
    Function to call a REST API using requests
    """
    try:
        print(f"Making GET request to: {url}")
        response = requests.get(url, headers=headers, params=params)
        
        # Check if request was successful
        response.raise_for_status()
        
        # Print status code
        print(f"Status Code: {response.status_code}")
        
        # Print response headers
        print("Response Headers:")
        for key, value in response.headers.items():
            print(f"  {key}: {value}")
        
        # Print response content
        print("\\nResponse Content:")
        print(json.dumps(response.json(), indent=2))
        
        return response.json()
        
    except requests.exceptions.RequestException as e:
        print(f"Error making request: {e}")
        return None

def generate_random_filename():
    """Generate a random .py filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Example API to call (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    # Additional example with headers
    headers = {
        'User-Agent': 'Python API Client',
        'Accept': 'application/json'
    }
    
    # Call the API
    data = call_rest_api(api_url, headers=headers)
    
    if data:
        # Generate random filename
        random_filename = generate_random_filename()
        print(f"\\nSaving API response to: {random_filename}")
        
        # Write the API response to a file
        with open(random_filename, 'w') as f:
            f.write("# API Response Data\\\\n")
            f.write("api_response = ")
            f.write(json.dumps(data, indent=2))
            f.write("\\n")
        
        print(f"Successfully saved to {random_filename}")

if __name__ == "__main__":
    main()
'''
    
    with open(script_random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Successfully created {script_random_filename}")

if __name__ == "__main__":
    main()