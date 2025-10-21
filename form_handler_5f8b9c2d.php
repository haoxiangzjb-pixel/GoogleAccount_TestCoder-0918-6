<?php
/**
 * PHP Script for Processing Form Data
 * This script handles form submissions, validates input, and processes the data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define a function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted using POST method
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Define variables and initialize with empty values
    $name = $email = $message = "";
    $nameErr = $emailErr = "";
    
    // Process name field
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
        }
    }
    
    // Process email field
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email address is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
        }
    }
    
    // Process message field
    if (!empty($_POST["message"])) {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // If there are no errors, process the form data
    if (empty($nameErr) && empty($emailErr)) {
        // In a real application, you would save the data to a database
        // For this example, we'll save to a text file
        
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Timestamp: " . date('Y-m-d H:i:s') . "\n";
        $data .= "-------------------------\n";
        
        // Save form data to a file
        $filename = "form_submissions.txt";
        file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);
        
        // Success message
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Thank you, <strong>" . $name . "</strong>, for contacting us.</p>";
        echo "<p>We have received your message and will get back to you at <strong>" . $email . "</strong>.</p>";
        
        // Log the submission (in a real application, you might send an email notification)
        error_log("Form submission from: " . $name . " (" . $email . ")");
    } else {
        // Display errors
        echo "<h2>Form Submission Error</h2>";
        echo "<p>Name Error: " . $nameErr . "</p>";
        echo "<p>Email Error: " . $emailErr . "</p>";
        
        // Provide a link to go back to the form
        echo '<p><a href="javascript:history.back()">Go back to form</a></p>';
    }
} else {
    // If the form wasn't submitted via POST, show the form
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input[type="text"], input[type="email"], textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            textarea { height: 100px; }
            .error { color: red; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message"></textarea>
            </div>
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>