from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """A route that returns JSON data"""
    sample_data = {
        'id': random.randint(1, 100),
        'name': ''.join(random.choices(string.ascii_letters, k=8)),
        'status': 'active',
        'items': ['item1', 'item2', 'item3'],
        'metadata': {
            'version': '1.0',
            'timestamp': '2023-01-01T00:00:00Z'
        }
    }
    return jsonify(sample_data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Welcome to the Flask app!'})

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)