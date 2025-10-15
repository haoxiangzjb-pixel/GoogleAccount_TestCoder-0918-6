import requests
import json

def fetch_and_save_data(url, output_file):
  """
  Fetches data from a REST API and saves it to a file.

  Args:
    url: The URL of the REST API endpoint.
    output_file: The name of the file to save the data to.
  """
  try:
    response = requests.get(url)
    response.raise_for_status() # Raises an exception for bad status codes (4xx or 5xx)

    data = response.json()

    with open(output_file, 'w', encoding='utf-8') as f:
      json.dump(data, f, indent=2)

    print(f"Data successfully fetched from {url} and saved to {output_file}")

  except requests.exceptions.RequestException as e:
    print(f"An error occurred while fetching data: {e}")
  except json.JSONDecodeError:
    print("Error: The response was not valid JSON.")
  except IOError as e:
    print(f"An error occurred while writing to the file: {e}")

if __name__ == "__main__":
  # Example API: JSONPlaceholder, a fake online REST API for testing
  api_url = "https://jsonplaceholder.typicode.com/posts/1"
  output_filename = "api_response.json"
  fetch_and_save_data(api_url, output_filename)
