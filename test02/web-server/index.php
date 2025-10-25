<!DOCTYPE html>
<html>
<head>
    <title>Test Web Application</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .container { max-width: 800px; margin: 0 auto; }
        .form-group { margin: 15px 0; }
        input[type="text"], input[type="password"] { padding: 8px; width: 200px; }
        input[type="submit"] { padding: 10px 20px; background: #007cba; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Welcome to Test Web Application</h1>
        
        <div class="form-group">
            <h2>Login Form</h2>
            <form action="login.php" method="POST">
                Username: <input type="text" name="username"><br>
                Password: <input type="password" name="password"><br>
                <input type="submit" value="Login">
            </form>
        </div>
        
        <div class="form-group">
            <h2>Search Products</h2>
            <form action="search.php" method="GET">
                Search: <input type="text" name="q">
                <input type="submit" value="Search">
            </form>
        </div>
        
        <div class="form-group">
            <h2>User Profile</h2>
            <form action="user_profile.php" method="GET">
                User ID: <input type="text" name="id">
                <input type="submit" value="View Profile">
            </form>
        </div>
    </div>
</body>
</html>
