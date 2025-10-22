<?php
/**
 * Form Processing Script
 * Handles form submission and processes the data
 */

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    
    // Get form fields (you can customize these based on your form)
    if (isset($_POST['name'])) {
        $formData['name'] = filter_input(INPUT_POST, 'name', FILTER_SANITIZE_STRING);
    }
    
    if (isset($_POST['email'])) {
        $formData['email'] = filter_input(INPUT_POST, 'email', FILTER_VALIDATE_EMAIL);
    }
    
    if (isset($_POST['message'])) {
        $formData['message'] = filter_input(INPUT_POST, 'message', FILTER_SANITIZE_STRING);
    }
    
    // Additional fields can be added as needed
    foreach ($_POST as $key => $value) {
        if (!in_array($key, ['name', 'email', 'message'])) {
            $formData[$key] = is_array($value) ? 
                filter_var_array($value, FILTER_SANITIZE_STRING) : 
                filter_input(INPUT_POST, $key, FILTER_SANITIZE_STRING);
        }
    }
    
    // Validation
    $errors = [];
    
    if (empty($formData['name'])) {
        $errors[] = 'Name is required';
    }
    
    if (empty($formData['email']) || !$formData['email']) {
        $errors[] = 'Valid email is required';
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // Here you would typically:
        // 1. Save to database
        // 2. Send email
        // 3. Write to file
        // 4. Perform other business logic
        
        // For demonstration, we'll just save to a file
        $timestamp = date('Y-m-d H:i:s');
        $logData = [
            'timestamp' => $timestamp,
            'formData' => $formData
        ];
        
        // Save form data to a log file
        $logFile = 'form_submissions.json';
        $existingData = [];
        
        if (file_exists($logFile)) {
            $existingData = json_decode(file_get_contents($logFile), true) ?: [];
        }
        
        $existingData[] = $logData;
        file_put_contents($logFile, json_encode($existingData, JSON_PRETTY_PRINT));
        
        // Success response
        $response = [
            'status' => 'success',
            'message' => 'Form submitted successfully!',
            'data' => $formData
        ];
    } else {
        // Error response
        $response = [
            'status' => 'error',
            'message' => 'Please correct the following errors:',
            'errors' => $errors
        ];
    }
    
    // Return JSON response (useful for AJAX forms)
    header('Content-Type: application/json');
    echo json_encode($response);
    exit;
} else {
    // If accessed directly without POST, show a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Test</title>
    </head>
    <body>
        <h2>Test Form</h2>
        <form method="POST" action="">
            <div>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required><br>
            </div>
            
            <div>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required><br>
            </div>
            
            <div>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea><br>
            </div>
            
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>
    <?php
}
?>