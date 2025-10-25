<?php
$servername = "mysql";
$username = "appuser";
$password = "password";
$dbname = "testdb";

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $user = $_POST['username'] ?? '';
    $pass = $_POST['password'] ?? '';
    
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Login Result</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .success { color: green; }
            .error { color: red; }
            .sql { background: #eee; padding: 10px; margin: 10px 0; font-family: monospace; }
        </style>
    </head>
    <body>
        <h1>Login Attempt</h1>
        <a href='index.php'>← Back to Home</a>
        <p><strong>Username:</strong> " . htmlspecialchars($user) . "</p>";
    
    // Vulnerable SQL for testing
    $sql = "SELECT * FROM users WHERE username = '$user' AND password = '$pass'";
    echo "<div class='sql'><strong>Generated SQL:</strong><br>" . htmlspecialchars($sql) . "</div>";
    
    $result = $conn->query($sql);
    
    if ($result && $result->num_rows > 0) {
        echo "<p class='success'>Login successful!</p>";
        $user_data = $result->fetch_assoc();
        echo "<p>Welcome, " . htmlspecialchars($user_data['full_name']) . "!</p>";
    } else {
        echo "<p class='error'>Login failed! Invalid username or password.</p>";
    }
    
    echo "</body></html>";
} else {
    header("Location: index.php");
    exit();
}

$conn->close();
?>
