import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_flask_app_content():
    """Return the content for the Flask app"""
    return '''from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """Route that returns JSON data"""
    sample_data = {
        'id': random.randint(1, 1000),
        'name': 'Sample Data',
        'items': ['item1', 'item2', 'item3'],
        'status': 'active'
    }
    return jsonify(sample_data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Welcome to the Flask app!'})

if __name__ == '__main__':
    app.run(debug=True)
'''

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    full_path = os.path.join('/workspace', random_filename)
    
    # Create the Flask app content
    flask_content = create_flask_app_content()
    
    # Write the content to the randomly named file
    with open(full_path, 'w') as f:
        f.write(flask_content)
    
    print(f"Flask app saved to: {full_path}")

if __name__ == "__main__":
    main()