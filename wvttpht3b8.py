from flask import Flask, jsonify
import random

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_json_data():
    """A route that returns JSON data"""
    json_data = {
        'id': random.randint(1, 100),
        'name': 'Sample Item',
        'value': 'Sample Value',
        'status': 'active',
        'timestamp': '2023-01-01T00:00:00Z'
    }
    return jsonify(json_data)

if __name__ == '__main__':
    app.run(debug=True)