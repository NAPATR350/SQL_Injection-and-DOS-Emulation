<?php
$db_config = [
    'host' => getenv('DB_HOST') ?: 'mysql',
    'username' => getenv('DB_USER') ?: 'appuser',
    'password' => getenv('DB_PASSWORD') ?: 'password',
    'database' => getenv('DB_NAME') ?: 'testdb'
];

function get_db_connection() {
    global $db_config;
    
    $conn = new mysqli(
        $db_config['host'],
        $db_config['username'], 
        $db_config['password'],
        $db_config['database']
    );

    if ($conn->connect_error) {
        die("Connection failed: " . $conn->connect_error);
    }
    
    return $conn;
}
?>
