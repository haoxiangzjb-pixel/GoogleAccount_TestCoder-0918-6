<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate required fields
    if (empty($name) || empty($email)) {
        http_response_code(400);
        echo "Name and email are required fields.";
        exit;
    }
    
    // Prepare data for saving
    $data = [
        'name' => $name,
        'email' => $email,
        'message' => $message,
        'timestamp' => date('Y-m-d H:i:s')
    ];
    
    // Save to a file (in JSON format for easy reading)
    $filename = 'form_submissions_' . date('Y-m-d') . '.json';
    $filepath = __DIR__ . '/' . $filename;
    
    // Read existing data if file exists
    $existingData = [];
    if (file_exists($filepath)) {
        $existingData = json_decode(file_get_contents($filepath), true) ?: [];
    }
    
    // Add new submission
    $existingData[] = $data;
    
    // Write back to file
    file_put_contents($filepath, json_encode($existingData, JSON_PRETTY_PRINT));
    
    // Return success response
    header('Content-Type: application/json');
    echo json_encode(['status' => 'success', 'message' => 'Form submitted successfully!']);
} else {
    // If not a POST request, show a simple form for testing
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