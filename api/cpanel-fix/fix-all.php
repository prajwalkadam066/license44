<?php
header('Content-Type: text/html; charset=utf-8');

echo "<!DOCTYPE html>
<html>
<head>
    <title>Fix All cPanel Issues</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background: #f5f5f5; }
        .container { max-width: 800px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; }
        .success { color: #28a745; padding: 10px; background: #d4edda; border: 1px solid #c3e6cb; margin: 10px 0; border-radius: 4px; }
        .error { color: #dc3545; padding: 10px; background: #f8d7da; border: 1px solid #f5c6cb; margin: 10px 0; border-radius: 4px; }
        .info { color: #004085; padding: 10px; background: #cce5ff; border: 1px solid #b8daff; margin: 10px 0; border-radius: 4px; }
        .warning { color: #856404; padding: 10px; background: #fff3cd; border: 1px solid #ffeeba; margin: 10px 0; border-radius: 4px; }
        h1 { color: #333; }
        h2 { color: #555; border-bottom: 2px solid #007bff; padding-bottom: 10px; margin-top: 30px; }
        code { background: #f4f4f4; padding: 2px 6px; border-radius: 3px; font-family: monospace; }
        .credentials { background: #e7f3ff; padding: 15px; border-left: 4px solid #2196F3; margin: 15px 0; }
        .section { margin: 20px 0; padding: 15px; border-left: 4px solid #007bff; background: #f8f9fa; }
    </style>
</head>
<body>
<div class='container'>
<h1>🔧 Fix All cPanel Database Issues</h1>
<div class='info'>This script will fix the notification settings table and create a default user if needed.</div>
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
    
    // ===================================
    // STEP 1: Fix notification_settings table
    // ===================================
    echo "<div class='section'>";
    echo "<h2>Step 1: Fix Notification Settings Table</h2>";
    
    $stmt = $pdo->query("SHOW TABLES LIKE 'notification_settings'");
    $tableExists = $stmt->rowCount() > 0;
    
    if ($tableExists) {
        echo "<div class='info'>📊 notification_settings table exists. Recreating with correct structure...</div>";
        $pdo->exec("DROP TABLE IF EXISTS notification_settings");
        echo "<div class='success'>✅ Dropped old notification_settings table</div>";
    }
    
    $pdo->exec("
        CREATE TABLE notification_settings (
            id INT AUTO_INCREMENT PRIMARY KEY,
            user_id VARCHAR(36) NOT NULL,
            email_notifications_enabled TINYINT(1) DEFAULT 1,
            notify_45_days TINYINT(1) DEFAULT 1,
            notify_30_days TINYINT(1) DEFAULT 1,
            notify_15_days TINYINT(1) DEFAULT 1,
            notify_7_days TINYINT(1) DEFAULT 1,
            notify_5_days TINYINT(1) DEFAULT 1,
            notify_1_day TINYINT(1) DEFAULT 1,
            notify_0_days TINYINT(1) DEFAULT 1,
            notification_time TIME DEFAULT '09:00:00',
            timezone VARCHAR(100) DEFAULT 'UTC',
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
            UNIQUE KEY unique_user_settings (user_id)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
    ");
    echo "<div class='success'>✅ Created notification_settings table with correct schema</div>";
    echo "</div>";
    
    // ===================================
    // STEP 2: Create default user if needed
    // ===================================
    echo "<div class='section'>";
    echo "<h2>Step 2: Check and Create Default User</h2>";
    
    $stmt = $pdo->query("SELECT COUNT(*) as count FROM users");
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    $userCount = $result['count'];
    
    echo "<div class='info'>📊 Total users in database: <strong>{$userCount}</strong></div>";
    
    if ($userCount > 0) {
        echo "<div class='success'>✅ Users already exist. No need to create default user.</div>";
        
        $stmt = $pdo->query("SELECT id, email, role FROM users LIMIT 3");
        $users = $stmt->fetchAll(PDO::FETCH_ASSOC);
        
        echo "<div class='info'>Existing users:<br>";
        foreach ($users as $user) {
            echo "  &nbsp;&nbsp;• {$user['email']} ({$user['role']})<br>";
        }
        echo "</div>";
    } else {
        echo "<div class='info'>Creating default admin user...</div>";
        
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
        $hashedPassword = password_hash($plaintextPassword, PASSWORD_BCRYPT);
        
        $stmt = $pdo->prepare("INSERT INTO users (id, email, password, role) VALUES (?, ?, ?, ?)");
        $stmt->execute([$userId, $email, $hashedPassword, 'admin']);
        
        echo "<div class='success'>✅ Created default admin user!</div>";
        echo "<div class='credentials'>";
        echo "<strong>🔑 Login Credentials:</strong><br><br>";
        echo "Email: <code>{$email}</code><br>";
        echo "Password: <code>{$plaintextPassword}</code><br>";
        echo "User ID: <code>{$userId}</code>";
        echo "</div>";
        echo "<div class='warning'>⚠️ Please change this password after first login!</div>";
    }
    echo "</div>";
    
    // ===================================
    // FINAL SUMMARY
    // ===================================
    echo "<div class='section' style='border-left-color: #28a745; background: #d4edda;'>";
    echo "<h2 style='border-bottom-color: #28a745;'>✅ All Fixes Completed Successfully!</h2>";
    echo "<div class='success'>";
    echo "<strong>Summary:</strong><br>";
    echo "✓ notification_settings table created/updated<br>";
    echo "✓ User account verified/created<br>";
    echo "✓ Database is ready for use<br><br>";
    echo "<strong>Next Steps:</strong><br>";
    echo "1. Test the notification settings page in your application<br>";
    echo "2. Log in and try saving notification settings<br>";
    echo "3. Delete this file for security: <code>api/cpanel-fix/fix-all.php</code>";
    echo "</div>";
    echo "</div>";
    
} catch (PDOException $e) {
    echo "<div class='error'>❌ Database Error: " . htmlspecialchars($e->getMessage()) . "</div>";
    echo "<div class='error'>Connection details used:<br>";
    echo "Host: {$host}:{$port}<br>";
    echo "Database: {$db_name}<br>";
    echo "Username: {$username}";
    echo "</div>";
} catch (Exception $e) {
    echo "<div class='error'>❌ Error: " . htmlspecialchars($e->getMessage()) . "</div>";
}

echo "</div></body></html>";
?>
