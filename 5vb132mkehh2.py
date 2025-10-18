import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        return x

def create_model(input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
    """
    Function to create and return a binary classifier model.
    
    Args:
        input_size (int): Size of the input features
        hidden_size1 (int): Size of the first hidden layer
        hidden_size2 (int): Size of the second hidden layer
        dropout_rate (float): Dropout rate for regularization
    
    Returns:
        BinaryClassifier: The created model
    """
    model = BinaryClassifier(
        input_size=input_size,
        hidden_size1=hidden_size1,
        hidden_size2=hidden_size2,
        dropout_rate=dropout_rate
    )
    return model

def save_model(model, filepath):
    """
    Save the model to the specified filepath.
    
    Args:
        model (nn.Module): The PyTorch model to save
        filepath (str): Path where the model should be saved
    """
    torch.save(model.state_dict(), filepath)
    print(f"Model saved to {filepath}")

def load_model(input_size, filepath, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
    """
    Load a model from the specified filepath.
    
    Args:
        input_size (int): Size of the input features
        filepath (str): Path from where the model should be loaded
        hidden_size1 (int): Size of the first hidden layer
        hidden_size2 (int): Size of the second hidden layer
        dropout_rate (float): Dropout rate for regularization
    
    Returns:
        BinaryClassifier: The loaded model
    """
    model = BinaryClassifier(
        input_size=input_size,
        hidden_size1=hidden_size1,
        hidden_size2=hidden_size2,
        dropout_rate=dropout_rate
    )
    model.load_state_dict(torch.load(filepath))
    model.eval()
    return model

# Example usage
if __name__ == "__main__":
    # Create a model for binary classification with 10 input features
    input_size = 10
    model = create_model(input_size)
    
    # Print the model architecture
    print("Model Architecture:")
    print(model)
    
    # Create a random input tensor to test the model
    test_input = torch.randn(1, input_size)
    print(f"\nInput shape: {test_input.shape}")
    
    # Forward pass
    output = model(test_input)
    print(f"Output: {output.item():.4f} (should be between 0 and 1 for binary classification)")
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    print(f"\nThis model code is saved in binary_classifier_model.py")