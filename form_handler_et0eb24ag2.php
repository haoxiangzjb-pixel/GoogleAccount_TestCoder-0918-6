<?php
// PHP script to handle form processing

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the request method is POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST['name']) ? sanitizeInput($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitizeInput($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitizeInput($_POST['message']) : '';
    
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
    
    // If no errors, process the data
    if (empty($errors)) {
        // Save form data to a file (for demonstration)
        $data = "Name: $name\n";
        $data .= "Email: $email\n";
        $data .= "Message: $message\n";
        $data .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
        $data .= "-------------------------\n";
        
        // Save to a file
        file_put_contents('form_submissions.txt', $data, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submitted</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; }
                .success { color: green; }
            </style>
        </head>
        <body>
            <h1>Form Submitted Successfully</h1>
            <p class='success'>Thank you for your submission, $name!</p>
            <p>We have received your message and will contact you at $email if needed.</p>
            <p><a href=''>Submit another form</a></p>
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
            echo "<li class='error'>$error</li>";
        }
        echo "</ul>";
        echo "<p><a href=''>Go back to form</a></p>
        </body>
        </html>";
    }
} else {
    // Display the form if not a POST request
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            form { max-width: 500px; }
            label { display: block; margin-top: 10px; }
            input, textarea { width: 100%; padding: 8px; margin-top: 5px; }
            input[type='submit'] { width: auto; padding: 10px 20px; margin-top: 15px; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method='post' action='" . htmlspecialchars($_SERVER["PHP_SELF"]) . "'>
            <label for='name'>Name:</label>
            <input type='text' id='name' name='name' required>
            
            <label for='email'>Email:</label>
            <input type='email' id='email' name='email' required>
            
            <label for='message'>Message:</label>
            <textarea id='message' name='message' rows='5' required></textarea>
            
            <input type='submit' value='Submit'>
        </form>
    </body>
    </html>";
}
?>