<?php
header('Content-Type: text/html; charset=utf-8');

echo "<!DOCTYPE html>
<html>
<head>
    <title>Fix Notification Settings Table</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background: #f5f5f5; }
        .container { max-width: 800px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; }
        .success { color: #28a745; padding: 10px; background: #d4edda; border: 1px solid #c3e6cb; margin: 10px 0; border-radius: 4px; }
        .error { color: #dc3545; padding: 10px; background: #f8d7da; border: 1px solid #f5c6cb; margin: 10px 0; border-radius: 4px; }
        .info { color: #004085; padding: 10px; background: #cce5ff; border: 1px solid #b8daff; margin: 10px 0; border-radius: 4px; }
        h1 { color: #333; }
        code { background: #f4f4f4; padding: 2px 6px; border-radius: 3px; }
    </style>
</head>
<body>
<div class='container'>
<h1>🔧 Fix Notification Settings Table</h1>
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
    
    // Check if table exists
    $stmt = $pdo->query("SHOW TABLES LIKE 'notification_settings'");
    $tableExists = $stmt->rowCount() > 0;
    
    if ($tableExists) {
        echo "<div class='info'>📊 notification_settings table exists. Checking structure...</div>";
        
        // Get current columns
        $stmt = $pdo->query("SHOW COLUMNS FROM notification_settings");
        $columns = $stmt->fetchAll(PDO::FETCH_ASSOC);
        
        echo "<div class='info'>Current columns:<br>";
        foreach ($columns as $col) {
            echo "  &nbsp;&nbsp;• {$col['Field']}: {$col['Type']}<br>";
        }
        echo "</div>";
        
        // Drop existing table
        echo "<div class='info'>🔧 Dropping existing notification_settings table...</div>";
        $pdo->exec("DROP TABLE IF EXISTS notification_settings");
        echo "<div class='success'>✅ Dropped notification_settings table</div>";
    } else {
        echo "<div class='info'>❌ notification_settings table does not exist. Creating it...</div>";
    }
    
    // Create the notification_settings table with correct schema
    echo "<div class='info'>🔧 Creating notification_settings table with correct schema...</div>";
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
    echo "<div class='success'>✅ Created notification_settings table successfully</div>";
    
    // Verify the new structure
    $stmt = $pdo->query("SHOW COLUMNS FROM notification_settings");
    $newColumns = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    echo "<div class='success'>New table structure:<br>";
    foreach ($newColumns as $col) {
        $default = $col['Default'] ? " (default: {$col['Default']})" : "";
        echo "  &nbsp;&nbsp;✓ {$col['Field']}: {$col['Type']}{$default}<br>";
    }
    echo "</div>";
    
    echo "<div class='success'><strong>✅ Notification settings table is ready!</strong></div>";
    echo "<div class='info'>You can now delete this file for security: <code>api/cpanel-fix/fix-notification-settings.php</code></div>";
    
} catch (PDOException $e) {
    echo "<div class='error'>❌ Database Error: " . htmlspecialchars($e->getMessage()) . "</div>";
} catch (Exception $e) {
    echo "<div class='error'>❌ Error: " . htmlspecialchars($e->getMessage()) . "</div>";
}

echo "</div></body></html>";
?>
