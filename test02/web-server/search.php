<?php
$servername = "mysql";
$username = "appuser";
$password = "password";
$dbname = "testdb";

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$search = $_GET['q'] ?? '';

echo "<!DOCTYPE html>
<html>
<head>
    <title>Search Results</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .result { background: #f5f5f5; padding: 10px; margin: 5px 0; }
        .sql { background: #eee; padding: 10px; margin: 10px 0; font-family: monospace; }
    </style>
</head>
<body>
    <h1>Product Search</h1>
    <a href='index.php'>← Back to Home</a>
    <form method='GET'>
        <input type='text' name='q' value='" . htmlspecialchars($search) . "' placeholder='Search products...'>
        <input type='submit' value='Search'>
    </form>";

if (!empty($search)) {
    // VULNERABLE SQL QUERY - for testing purposes
    $sql = "SELECT * FROM products WHERE name LIKE '%$search%' OR description LIKE '%$search%'";
    
    echo "<div class='sql'><strong>Generated SQL:</strong><br>" . htmlspecialchars($sql) . "</div>";
    
    $result = $conn->query($sql);
    
    if ($result) {
        if ($result->num_rows > 0) {
            echo "<h3>Search Results (" . $result->num_rows . " products found):</h3>";
            while($row = $result->fetch_assoc()) {
                echo "<div class='result'>
                        <strong>" . htmlspecialchars($row["name"]) . "</strong><br>
                        Price: $" . $row["price"] . "<br>
                        Category: " . htmlspecialchars($row["category"]) . "<br>
                        Description: " . htmlspecialchars($row["description"]) . "
                      </div>";
            }
        } else {
            echo "<p>No products found.</p>";
        }
    } else {
        echo "<p>Database error: " . $conn->error . "</p>";
    }
}

$conn->close();
echo "</body></html>";
?>
