<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, sanitizes data, and saves it.
 */

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Initialize variables to store form data
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
    $hasError = false;
    
    // Process name field
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $hasError = true;
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
            $hasError = true;
        }
    }
    
    // Process email field
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $hasError = true;
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email address is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $hasError = true;
        }
    }
    
    // Process message field
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
        $hasError = true;
    } else {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // If no errors, save the data
    if (!$hasError) {
        // Prepare data to save
        $formData = array(
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        );
        
        // Save to a file (in JSON format)
        $filename = "form_submissions.json";
        $jsonData = json_encode($formData) . "\n";
        
        // Append to file
        file_put_contents($filename, $jsonData, FILE_APPEND | LOCK_EX);
        
        // Success message
        $successMessage = "Form submitted successfully!";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Processing Example</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; }
        .error { color: red; }
        .success { color: green; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="email"], textarea {
            width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;
        }
        textarea { height: 100px; }
        input[type="submit"] {
            background-color: #4CAF50; color: white; padding: 10px 20px;
            border: none; border-radius: 4px; cursor: pointer;
        }
        input[type="submit"]:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <h2>Contact Form</h2>
    
    <?php if (isset($successMessage)): ?>
        <p class="success"><?php echo $successMessage; ?></p>
    <?php endif; ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($name) ? $name : ''; ?>">
            <span class="error"><?php echo $nameErr; ?></span>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($email) ? $email : ''; ?>">
            <span class="error"><?php echo $emailErr; ?></span>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message"><?php echo isset($message) ? $message : ''; ?></textarea>
            <span class="error"><?php echo $messageErr; ?></span>
        </div>
        
        <input type="submit" value="Submit">
    </form>
    
    <h3>How This Script Works:</h3>
    <p>This PHP script demonstrates form processing with:</p>
    <ul>
        <li>Input validation for required fields</li>
        <li>Email format validation</li>
        <li>Name format validation (letters and spaces only)</li>
        <li>Input sanitization to prevent XSS attacks</li>
        <li>Error handling and display</li>
        <li>Data saving to a JSON file</li>
    </ul>
</body>
</html>