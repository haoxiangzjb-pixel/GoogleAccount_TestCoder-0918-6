import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Generate training data
X_train, y_train = generate_data(1000)

# Build a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=50, verbose=1)

# Print model summary
print("\nModel Summary:")
model.summary()

# Test the model with some new data
X_test, y_test = generate_data(5)
predictions = model.predict(X_test)

print("\nTest Results:")
for i in range(5):
    print(f"Input: {X_test[i][0]:.3f}, True Value: {y_test[i][0]:.3f}, Predicted: {predictions[i][0]:.3f}")

# Save the model
model.save('linear_regression_trained_model.h5')
print("\nModel saved as 'linear_regression_trained_model.h5'")

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
print(f"\nThis script is saved as 'linear_regression_model.py', but a random filename would be: {random_filename}")