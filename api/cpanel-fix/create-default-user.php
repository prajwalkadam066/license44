<?php
header('Content-Type: text/html; charset=utf-8');

echo "<!DOCTYPE html>
<html>
<head>
    <title>Create Default Admin User</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background: #f5f5f5; }
        .container { max-width: 800px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; }
        .success { color: #28a745; padding: 10px; background: #d4edda; border: 1px solid #c3e6cb; margin: 10px 0; border-radius: 4px; }
        .error { color: #dc3545; padding: 10px; background: #f8d7da; border: 1px solid #f5c6cb; margin: 10px 0; border-radius: 4px; }
        .info { color: #004085; padding: 10px; background: #cce5ff; border: 1px solid #b8daff; margin: 10px 0; border-radius: 4px; }
        .warning { color: #856404; padding: 10px; background: #fff3cd; border: 1px solid #ffeeba; margin: 10px 0; border-radius: 4px; }
        h1 { color: #333; }
        code { background: #f4f4f4; padding: 2px 6px; border-radius: 3px; font-family: monospace; }
        .credentials { background: #e7f3ff; padding: 15px; border-left: 4px solid #2196F3; margin: 15px 0; }
    </style>
</head>
<body>
<div class='container'>
<h1>👤 Create Default Admin User</h1>
";

try {
    // Database connection
    $host = getenv('MYSQL_HOST') ?: "82.25.105.94";
    $port = getenv('MYSQL_PORT') ?: "3306";
    $db_name = getenv('MYSQL_DATABASE') ?: "cybaemtechnet_LMS_Project";
    $username = getenv('MYSQL_USER') ?: "cybaemtechnet_LMS_Project";
    $password = getenv('MYSQL_PASSWORD') ?: "PrajwalAK12";
    
    $dsn = "mysql:host={$host};port={$port};dbname={$db_name};charset=utf8mb4";
    $pdo = new PDO($dsn, $username, $password, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::MYSQL_ATTR_INIT_COMMAND => "SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci"
    ]);
    
    echo "<div class='success'>✅ Connected to MySQL database: <code>{$db_name}</code> at <code>{$host}</code></div>";
    
    // Check if users exist
    $stmt = $pdo->query("SELECT COUNT(*) as count FROM users");
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    $userCount = $result['count'];
    
    echo "<div class='info'>📊 Total users in database: <strong>{$userCount}</strong></div>";
    
    if ($userCount > 0) {
        echo "<div class='warning'>⚠️ Users already exist in the database. No need to create default user.</div>";
        
        // Show existing users
        $stmt = $pdo->query("SELECT id, email, role FROM users LIMIT 5");
        $users = $stmt->fetchAll(PDO::FETCH_ASSOC);
        
        echo "<div class='info'>Existing users:<br>";
        foreach ($users as $user) {
            echo "  &nbsp;&nbsp;• {$user['email']} ({$user['role']})<br>";
        }
        echo "</div>";
    } else {
        echo "<div class='info'>Creating a default admin user...</div>";
        
        // Generate UUID (PHP version compatible)
        function generateUUID() {
            return sprintf('%04x%04x-%04x-%04x-%04x-%04x%04x%04x',
                mt_rand(0, 0xffff), mt_rand(0, 0xffff),
                mt_rand(0, 0xffff),
                mt_rand(0, 0x0fff) | 0x4000,
                mt_rand(0, 0x3fff) | 0x8000,
                mt_rand(0, 0xffff), mt_rand(0, 0xffff), mt_rand(0, 0xffff)
            );
        }
        
        $userId = generateUUID();
        $email = 'admin@licensehub.com';
        $plaintextPassword = 'admin123';
        
        // Hash password using bcrypt
        $hashedPassword = password_hash($plaintextPassword, PASSWORD_BCRYPT);
        
        // Insert user
        $stmt = $pdo->prepare("INSERT INTO users (id, email, password, role) VALUES (?, ?, ?, ?)");
        $stmt->execute([$userId, $email, $hashedPassword, 'admin']);
        
        echo "<div class='success'>✅ Created default admin user successfully!</div>";
        echo "<div class='credentials'>";
        echo "<strong>Login Credentials:</strong><br><br>";
        echo "Email: <code>{$email}</code><br>";
        echo "Password: <code>{$plaintextPassword}</code><br>";
        echo "User ID: <code>{$userId}</code>";
        echo "</div>";
        echo "<div class='warning'>⚠️ Please change the password after first login for security!</div>";
        echo "<div class='info'>You can now delete this file for security: <code>api/cpanel-fix/create-default-user.php</code></div>";
    }
    
} catch (PDOException $e) {
    echo "<div class='error'>❌ Database Error: " . htmlspecialchars($e->getMessage()) . "</div>";
} catch (Exception $e) {
    echo "<div class='error'>❌ Error: " . htmlspecialchars($e->getMessage()) . "</div>";
}

echo "</div></body></html>";
?>
