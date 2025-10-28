<?php
// Form Handler Script

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST["name"]) ? sanitizeInput($_POST["name"]) : "";
    $email = isset($_POST["email"]) ? sanitizeInput($_POST["email"]) : "";
    $message = isset($_POST["message"]) ? sanitizeInput($_POST["message"]) : "";
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save data
    if (empty($errors)) {
        // Create data string to save
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Submitted at: " . date("Y-m-d H:i:s") . "\n";
        $data .= "------------------------\n";
        
        // Save to file
        $filename = "form_submissions.txt";
        file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);
        
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; }
                .success { color: green; }
            </style>
        </head>
        <body>
            <h1>Form Submitted Successfully!</h1>
            <p class='success'>Thank you for your submission, " . htmlspecialchars($name) . ".</p>
            <p>Your message has been saved.</p>
            <a href=''>Submit another form</a>
        </body>
        </html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; }
                .error { color: red; }
            </style>
        </head>
        <body>
            <h1>Form Errors</h1>
            <ul>";
        foreach ($errors as $error) {
            echo "<li class='error'>" . htmlspecialchars($error) . "</li>";
        }
        echo "</ul>
            <a href=''>Go back to form</a>
        </body>
        </html>";
    }
} else {
    // Display the form
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 300px; padding: 8px; }
            textarea { height: 100px; }
            input[type='submit'] { 
                background-color: #4CAF50;
                color: white;
                padding: 10px 15px;
                border: none;
                cursor: pointer;
            }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method='post' action=''>
            <div class='form-group'>
                <label for='name'>Name:</label>
                <input type='text' id='name' name='name' required>
            </div>
            
            <div class='form-group'>
                <label for='email'>Email:</label>
                <input type='email' id='email' name='email' required>
            </div>
            
            <div class='form-group'>
                <label for='message'>Message:</label>
                <textarea id='message' name='message' required></textarea>
            </div>
            
            <input type='submit' value='Submit'>
        </form>
    </body>
    </html>";
}
?>