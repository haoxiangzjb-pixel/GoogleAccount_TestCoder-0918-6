<?php
/**
 * Form Handler Script
 * Processes form data and saves to a file with random name
 */

// Function to generate a random filename
function generateRandomFilename($extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all form fields
    foreach ($_POST as $key => $value) {
        if (is_array($value)) {
            $formData[$key] = array_map('htmlspecialchars', $value);
        } else {
            $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Generate random filename
    $randomFilename = generateRandomFilename('txt');
    $filePath = __DIR__ . '/' . $randomFilename;
    
    // Prepare data to save
    $output = "Form Submission Data:\n";
    $output .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
    $output .= "------------------------\n";
    
    foreach ($formData as $key => $value) {
        if (is_array($value)) {
            $output .= $key . ": " . implode(', ', $value) . "\n";
        } else {
            $output .= $key . ": " . $value . "\n";
        }
    }
    
    $output .= "\n";
    
    // Save form data to file
    if (file_put_contents($filePath, $output)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Your data has been saved to: <strong>" . htmlspecialchars($randomFilename) . "</strong></p>";
        echo "<p><a href='form.html'>Submit another form</a></p>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Could not save the data to a file.</p>";
    }
} else {
    // If accessed directly without POST, show an example form
    echo "<!DOCTYPE html>
<html>
<head>
    <title>Sample Form</title>
</head>
<body>
    <h2>Sample Form for Testing</h2>
    <form method='POST' action=''>
        <p>
            <label for='name'>Name:</label><br>
            <input type='text' id='name' name='name' required>
        </p>
        <p>
            <label for='email'>Email:</label><br>
            <input type='email' id='email' name='email' required>
        </p>
        <p>
            <label for='message'>Message:</label><br>
            <textarea id='message' name='message' rows='5' cols='40'></textarea>
        </p>
        <p>
            <label for='gender'>Gender:</label><br>
            <select name='gender' id='gender'>
                <option value='male'>Male</option>
                <option value='female'>Female</option>
                <option value='other'>Other</option>
            </select>
        </p>
        <p>
            <label>Interests:<br>
            <input type='checkbox' name='interests[]' value='sports'> Sports<br>
            <input type='checkbox' name='interests[]' value='music'> Music<br>
            <input type='checkbox' name='interests[]' value='reading'> Reading<br>
            </label>
        </p>
        <p>
            <input type='submit' value='Submit'>
        </p>
    </form>
</body>
</html>";
}
?>