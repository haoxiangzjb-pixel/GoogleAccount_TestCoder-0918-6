from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/api/users', methods=['GET'])
def get_users():
    """Route that returns JSON data with user information"""
    users_data = {
        'status': 'success',
        'count': 5,
        'users': [
            {'id': 1, 'name': 'John Doe', 'role': 'admin'},
            {'id': 2, 'name': 'Jane Smith', 'role': 'user'},
            {'id': 3, 'name': 'Bob Johnson', 'role': 'user'},
            {'id': 4, 'name': 'Alice Williams', 'role': 'moderator'},
            {'id': 5, 'name': 'Charlie Brown', 'role': 'user'}
        ],
        'message': 'Users retrieved successfully'
    }
    return jsonify(users_data)

@app.route('/api/status', methods=['GET'])
def get_status():
    """Simple status route that returns JSON"""
    status_data = {
        'status': 'healthy',
        'timestamp': '2023-06-15T10:30:00Z',
        'version': '1.0.0'
    }
    return jsonify(status_data)

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)