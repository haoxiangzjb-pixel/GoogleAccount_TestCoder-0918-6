import numpy as np
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with timestamp"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    return f"tf_linear_model_{timestamp}_{random_string}.py"

# Define the content of the TensorFlow linear regression script
tf_script_content = '''
import tensorflow as tf
import numpy as np

# Define the linear regression model
def create_linear_regression_model():
    # Create a simple model: y = wx + b
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(units=1, input_shape=(1,))
    ])
    
    # Compile the model
    model.compile(
        optimizer='sgd',  # Stochastic Gradient Descent
        loss='mean_squared_error',
        metrics=['mae']  # Mean Absolute Error
    )
    
    return model

# Generate some sample data for training
def generate_sample_data():
    # y = 2x + 1 + noise
    X = np.random.randn(1000, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(1000, 1).astype(np.float32)
    return X, y

# Main execution
if __name__ == "__main__":
    print("Creating linear regression model...")
    
    # Create the model
    model = create_linear_regression_model()
    
    # Print model summary
    print("\\nModel Architecture:")
    model.summary()
    
    # Generate sample data
    X_train, y_train = generate_sample_data()
    
    print(f"\\nTraining data shape: X={X_train.shape}, y={y_train.shape}")
    
    # Train the model
    print("\\nTraining the model...")
    history = model.fit(X_train, y_train, epochs=50, verbose=0)
    
    # Print final loss
    print(f"Final training loss: {history.history['loss'][-1]:.4f}")
    
    # Test the model with some new data
    X_test = np.array([[0.0], [1.0], [2.0], [-1.0]], dtype=np.float32)
    predictions = model.predict(X_test)
    
    print("\\nTest predictions:")
    for i in range(len(X_test)):
        print(f"Input: {X_test[i][0]:.2f}, Predicted: {predictions[i][0]:.2f}, Expected (2x+1): {2*X_test[i][0]+1:.2f}")
    
    print("\\nLinear regression model training completed successfully!")
'''

# Generate a random filename
random_filename = generate_random_filename()

# Write the TensorFlow script to the randomly named file
with open(random_filename, 'w') as f:
    f.write(tf_script_content)

print(f"TensorFlow linear regression script created and saved as: {random_filename}")
print("The script contains a complete linear regression model implementation using TensorFlow.")
print("To run it, you'll need to have TensorFlow installed: pip install tensorflow")