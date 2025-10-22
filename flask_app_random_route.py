from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_data():
    """A route that returns JSON data"""
    # Generate some random JSON data
    random_data = {
        'id': random.randint(1, 1000),
        'name': ''.join(random.choices(string.ascii_letters, k=10)),
        'value': random.uniform(1.0, 100.0),
        'status': random.choice(['active', 'inactive', 'pending']),
        'items': [random.randint(1, 100) for _ in range(5)]
    }
    
    return jsonify(random_data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Flask app with JSON route is running!'})

if __name__ == '__main__':
    app.run(debug=True)