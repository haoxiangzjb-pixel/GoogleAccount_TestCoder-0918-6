import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and display the response
    """
    try:
        # Using JSONPlaceholder as a demo API
        url = "https://jsonplaceholder.typicode.com/posts/1"
        
        # Make a GET request
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:")
            print(json.dumps(response.json(), indent=2))
            
            # Save response to a file
            with open("api_response.json", "w") as f:
                json.dump(response.json(), f, indent=2)
            
            print("\nResponse saved to api_response.json")
        else:
            print(f"API call failed with status code: {response.status_code}")
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    call_rest_api()