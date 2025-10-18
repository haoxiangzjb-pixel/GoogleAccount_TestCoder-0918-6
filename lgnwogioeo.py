import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # Example: 5 input features, 10 neurons
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Display model summary
model.summary()

# Example: Create some dummy data to test the model
x_train = np.random.random((100, 5))  # 100 samples, 5 features each
y_train = np.random.randint(0, 10, size=(100,))  # 100 labels from 0 to 9

# Train the model for a few epochs
model.fit(x_train, y_train, epochs=5, batch_size=10)

# Save the model
model.save('simple_model.h5')

print("Model created, trained, and saved successfully!")