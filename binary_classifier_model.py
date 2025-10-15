import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32):
        super(BinaryClassifier, self).__init__()
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        self.dropout = nn.Dropout(0.2)  # Dropout for regularization
        
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))  # Apply ReLU activation to first layer
        x = self.dropout(x)  # Apply dropout
        x = F.relu(self.fc2(x))  # Apply ReLU activation to second layer
        x = self.dropout(x)  # Apply dropout
        x = torch.sigmoid(self.fc3(x))  # Sigmoid activation for binary classification
        return x

# Example usage
if __name__ == "__main__":
    # Create a model instance (e.g., for a dataset with 10 features)
    model = BinaryClassifier(input_size=10)
    
    # Print model architecture
    print(model)
    
    # Create a sample input tensor (batch size of 5, with 10 features each)
    sample_input = torch.randn(5, 10)
    
    # Get model predictions
    with torch.no_grad():  # Disable gradient computation for inference
        predictions = model(sample_input)
    
    print(f"Input shape: {sample_input.shape}")
    print(f"Output shape: {predictions.shape}")
    print(f"Sample predictions: {predictions.flatten()}")