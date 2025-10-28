-- ============================================
-- LicenseHub Enterprise - MySQL Queries (COMPLETE)
-- Database Management Commands & Queries
-- COMPLETE VERSION - With All Currencies & Sample Data
-- ============================================

-- ============================================
-- STEP 1: CREATE TABLES WITHOUT FOREIGN KEYS
-- ============================================

-- Drop tables if they exist (BE CAREFUL - THIS DELETES DATA!)
-- Uncomment the following lines ONLY if you want to recreate from scratch
-- DROP TABLE IF EXISTS `email_notifications`;
-- DROP TABLE IF EXISTS `user_roles`;
-- DROP TABLE IF EXISTS `notification_settings`;
-- DROP TABLE IF EXISTS `license_purchases`;
-- DROP TABLE IF EXISTS `vendors`;
-- DROP TABLE IF EXISTS `clients`;
-- DROP TABLE IF EXISTS `currencies`;
-- DROP TABLE IF EXISTS `users`;

-- Create Users Table (No dependencies)
CREATE TABLE IF NOT EXISTS `users` (
  `id` VARCHAR(36) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `role` VARCHAR(50) DEFAULT 'user',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Currencies Table (No dependencies)
CREATE TABLE IF NOT EXISTS `currencies` (
  `id` INT AUTO_INCREMENT,
  `code` VARCHAR(10) NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  `symbol` VARCHAR(10) NOT NULL,
  `exchange_rate_to_inr` DECIMAL(10,4) DEFAULT 1.0000,
  `is_default` TINYINT(1) DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Clients Table (Depends on users and currencies)
CREATE TABLE IF NOT EXISTS `clients` (
  `id` VARCHAR(36) NOT NULL,
  `user_id` VARCHAR(36) DEFAULT NULL,
  `name` VARCHAR(255) NOT NULL,
  `contact_person` VARCHAR(255) DEFAULT NULL,
  `phone` VARCHAR(50) DEFAULT NULL,
  `email` VARCHAR(255) DEFAULT NULL,
  `address` TEXT DEFAULT NULL,
  `company_name` VARCHAR(255) DEFAULT NULL,
  `gst_treatment` VARCHAR(100) DEFAULT NULL,
  `source_of_supply` VARCHAR(100) DEFAULT NULL,
  `gst` VARCHAR(50) DEFAULT NULL,
  `currency_id` INT DEFAULT NULL,
  `mode_of_payment` VARCHAR(100) DEFAULT NULL,
  `amount` DECIMAL(15,2) DEFAULT NULL,
  `quantity` INT DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `currency_id` (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Add serial_no column to clients (if not exists)
-- Note: This may fail if column already exists - that's OK
ALTER TABLE `clients` ADD COLUMN `serial_no` INT AUTO_INCREMENT UNIQUE AFTER `id`;

-- Create Vendors Table (Depends on currencies)
CREATE TABLE IF NOT EXISTS `vendors` (
  `id` INT AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `contact_person` VARCHAR(255) DEFAULT NULL,
  `email` VARCHAR(255) DEFAULT NULL,
  `phone` VARCHAR(50) DEFAULT NULL,
  `address` TEXT DEFAULT NULL,
  `company_name` VARCHAR(255) DEFAULT NULL,
  `gst_treatment` VARCHAR(100) DEFAULT NULL,
  `source_of_supply` VARCHAR(100) DEFAULT NULL,
  `gst` VARCHAR(50) DEFAULT NULL,
  `currency_id` INT DEFAULT NULL,
  `mode_of_payment` VARCHAR(100) DEFAULT NULL,
  `amount` DECIMAL(15,2) DEFAULT NULL,
  `quantity` INT DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `currency_id` (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create License Purchases Table (Depends on clients and users)
CREATE TABLE IF NOT EXISTS `license_purchases` (
  `id` VARCHAR(36) NOT NULL,
  `client_id` VARCHAR(36) DEFAULT NULL,
  `user_id` VARCHAR(36) DEFAULT NULL,
  `tool_name` VARCHAR(255) DEFAULT NULL,
  `make` VARCHAR(255) DEFAULT NULL,
  `model` VARCHAR(255) DEFAULT NULL,
  `version` VARCHAR(100) DEFAULT NULL,
  `vendor` VARCHAR(255) DEFAULT NULL,
  `purchase_date` DATE DEFAULT NULL,
  `expiration_date` DATE DEFAULT NULL,
  `quantity` INT DEFAULT 1,
  `cost_per_user` DECIMAL(15,2) DEFAULT NULL,
  `total_cost` DECIMAL(15,2) DEFAULT NULL,
  `total_cost_inr` DECIMAL(15,2) DEFAULT NULL,
  `invoice_no` VARCHAR(100) DEFAULT NULL,
  `serial_no` VARCHAR(100) DEFAULT NULL,
  `currency_code` VARCHAR(10) DEFAULT 'INR',
  `original_amount` DECIMAL(15,2) DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`),
  KEY `user_id` (`user_id`),
  KEY `expiration_date` (`expiration_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Notification Settings Table (Depends on users)
CREATE TABLE IF NOT EXISTS `notification_settings` (
  `id` INT AUTO_INCREMENT,
  `user_id` VARCHAR(36) NOT NULL,
  `notify_45_days` TINYINT(1) DEFAULT 0,
  `notify_30_days` TINYINT(1) DEFAULT 1,
  `notify_15_days` TINYINT(1) DEFAULT 1,
  `notify_7_days` TINYINT(1) DEFAULT 1,
  `notify_5_days` TINYINT(1) DEFAULT 0,
  `notify_1_day` TINYINT(1) DEFAULT 1,
  `notify_0_days` TINYINT(1) DEFAULT 1,
  `email_notifications_enabled` TINYINT(1) DEFAULT 1,
  `notification_time` TIME DEFAULT '09:00:00',
  `timezone` VARCHAR(50) DEFAULT 'UTC',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_notification` (`user_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Email Notifications Table (Depends on license_purchases)
CREATE TABLE IF NOT EXISTS `email_notifications` (
  `id` INT AUTO_INCREMENT,
  `license_id` VARCHAR(36) NOT NULL,
  `notification_type` VARCHAR(50) NOT NULL,
  `email_status` VARCHAR(50) DEFAULT 'pending',
  `email_subject` VARCHAR(255) DEFAULT NULL,
  `email_body` TEXT DEFAULT NULL,
  `email_sent_at` TIMESTAMP NULL DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `license_id` (`license_id`),
  KEY `email_sent_at` (`email_sent_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create User Roles Table (Depends on users)
CREATE TABLE IF NOT EXISTS `user_roles` (
  `id` INT AUTO_INCREMENT,
  `user_id` VARCHAR(36) NOT NULL,
  `role_type` VARCHAR(50) NOT NULL,
  `can_create` TINYINT(1) DEFAULT 0,
  `can_read` TINYINT(1) DEFAULT 1,
  `can_update` TINYINT(1) DEFAULT 0,
  `can_delete` TINYINT(1) DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_role` (`user_id`, `role_type`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- STEP 2: ADD FOREIGN KEY CONSTRAINTS (OPTIONAL)
-- Only run if your database supports InnoDB and you want foreign keys
-- ============================================

-- Note: If these fail, just skip them - the application works without foreign keys

-- Add foreign key for clients.user_id
ALTER TABLE `clients` 
ADD CONSTRAINT `fk_clients_user_id` 
FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) 
ON DELETE SET NULL ON UPDATE CASCADE;

-- Add foreign key for clients.currency_id
ALTER TABLE `clients` 
ADD CONSTRAINT `fk_clients_currency_id` 
FOREIGN KEY (`currency_id`) REFERENCES `currencies`(`id`) 
ON DELETE SET NULL ON UPDATE CASCADE;

-- Add foreign key for vendors.currency_id
ALTER TABLE `vendors` 
ADD CONSTRAINT `fk_vendors_currency_id` 
FOREIGN KEY (`currency_id`) REFERENCES `currencies`(`id`) 
ON DELETE SET NULL ON UPDATE CASCADE;

-- Add foreign key for license_purchases.client_id
ALTER TABLE `license_purchases` 
ADD CONSTRAINT `fk_license_purchases_client_id` 
FOREIGN KEY (`client_id`) REFERENCES `clients`(`id`) 
ON DELETE CASCADE ON UPDATE CASCADE;

-- Add foreign key for license_purchases.user_id
ALTER TABLE `license_purchases` 
ADD CONSTRAINT `fk_license_purchases_user_id` 
FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) 
ON DELETE SET NULL ON UPDATE CASCADE;

-- Add foreign key for notification_settings.user_id
ALTER TABLE `notification_settings` 
ADD CONSTRAINT `fk_notification_settings_user_id` 
FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) 
ON DELETE CASCADE ON UPDATE CASCADE;

-- Add foreign key for email_notifications.license_id
ALTER TABLE `email_notifications` 
ADD CONSTRAINT `fk_email_notifications_license_id` 
FOREIGN KEY (`license_id`) REFERENCES `license_purchases`(`id`) 
ON DELETE CASCADE ON UPDATE CASCADE;

-- Add foreign key for user_roles.user_id
ALTER TABLE `user_roles` 
ADD CONSTRAINT `fk_user_roles_user_id` 
FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) 
ON DELETE CASCADE ON UPDATE CASCADE;

-- ============================================
-- STEP 3: INSERT DEFAULT DATA
-- ============================================

-- ============================================
-- 3.1 INSERT DEFAULT USERS
-- ============================================
-- Password for all users: "password"
-- Password hash: $2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi

INSERT INTO `users` (`id`, `email`, `password`, `role`) VALUES
(UUID(), 'admin@licensehub.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin'),
(UUID(), 'accounts@licensehub.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'accounts'),
(UUID(), 'user@licensehub.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user')
ON DUPLICATE KEY UPDATE `email` = VALUES(`email`);

-- ============================================
-- 3.2 INSERT COMPREHENSIVE CURRENCY LIST
-- ============================================
-- 60+ Major World Currencies with Current Exchange Rates to INR
-- Exchange rates are approximate as of 2025 and should be updated regularly

INSERT INTO `currencies` (`code`, `name`, `symbol`, `exchange_rate_to_inr`, `is_default`) VALUES
-- Default Currency
('INR', 'Indian Rupee', '₹', 1.0000, 1),

-- Major World Currencies
('USD', 'US Dollar', '$', 83.1200, 0),
('EUR', 'Euro', '€', 90.3400, 0),
('GBP', 'British Pound Sterling', '£', 105.6700, 0),
('JPY', 'Japanese Yen', '¥', 0.5600, 0),
('CHF', 'Swiss Franc', 'CHF', 93.4500, 0),
('CAD', 'Canadian Dollar', 'C$', 61.5600, 0),
('AUD', 'Australian Dollar', 'A$', 54.7800, 0),
('NZD', 'New Zealand Dollar', 'NZ$', 50.9800, 0),
('CNY', 'Chinese Yuan', '¥', 11.4700, 0),

-- Middle East & Africa
('AED', 'UAE Dirham', 'د.إ', 22.6500, 0),
('SAR', 'Saudi Riyal', 'ر.س', 22.1700, 0),
('QAR', 'Qatari Riyal', 'ر.ق', 22.8300, 0),
('KWD', 'Kuwaiti Dinar', 'د.ك', 270.5400, 0),
('BHD', 'Bahraini Dinar', '.د.ب', 220.4500, 0),
('OMR', 'Omani Rial', 'ر.ع.', 216.1200, 0),
('JOD', 'Jordanian Dinar', 'د.ا', 117.2300, 0),
('EGP', 'Egyptian Pound', 'ج.م', 1.6800, 0),
('ZAR', 'South African Rand', 'R', 4.5600, 0),
('NGN', 'Nigerian Naira', '₦', 0.0540, 0),
('KES', 'Kenyan Shilling', 'KSh', 0.6400, 0),
('MAD', 'Moroccan Dirham', 'د.م.', 8.3200, 0),

-- Asia Pacific
('SGD', 'Singapore Dollar', 'S$', 61.8900, 0),
('HKD', 'Hong Kong Dollar', 'HK$', 10.6700, 0),
('KRW', 'South Korean Won', '₩', 0.0620, 0),
('THB', 'Thai Baht', '฿', 2.4100, 0),
('MYR', 'Malaysian Ringgit', 'RM', 18.6700, 0),
('IDR', 'Indonesian Rupiah', 'Rp', 0.0052, 0),
('PHP', 'Philippine Peso', '₱', 1.4500, 0),
('VND', 'Vietnamese Dong', '₫', 0.0033, 0),
('PKR', 'Pakistani Rupee', '₨', 0.2980, 0),
('BDT', 'Bangladeshi Taka', '৳', 0.7600, 0),
('LKR', 'Sri Lankan Rupee', '₨', 0.2750, 0),
('NPR', 'Nepalese Rupee', '₨', 0.6200, 0),
('MMK', 'Myanmar Kyat', 'K', 0.0396, 0),

-- Europe
('SEK', 'Swedish Krona', 'kr', 7.8900, 0),
('NOK', 'Norwegian Krone', 'kr', 7.6500, 0),
('DKK', 'Danish Krone', 'kr', 12.1100, 0),
('PLN', 'Polish Złoty', 'zł', 20.8700, 0),
('CZK', 'Czech Koruna', 'Kč', 3.6500, 0),
('HUF', 'Hungarian Forint', 'Ft', 0.2300, 0),
('RON', 'Romanian Leu', 'lei', 18.2300, 0),
('BGN', 'Bulgarian Lev', 'лв', 46.1900, 0),
('HRK', 'Croatian Kuna', 'kn', 12.0100, 0),
('RUB', 'Russian Ruble', '₽', 0.8700, 0),
('TRY', 'Turkish Lira', '₺', 2.4500, 0),
('UAH', 'Ukrainian Hryvnia', '₴', 2.0100, 0),
('ILS', 'Israeli New Shekel', '₪', 22.7800, 0),

-- Americas
('MXN', 'Mexican Peso', '$', 4.8700, 0),
('BRL', 'Brazilian Real', 'R$', 16.5400, 0),
('ARS', 'Argentine Peso', '$', 0.0850, 0),
('CLP', 'Chilean Peso', '$', 0.0850, 0),
('COP', 'Colombian Peso', '$', 0.0210, 0),
('PEN', 'Peruvian Sol', 'S/', 21.8900, 0),
('UYU', 'Uruguayan Peso', '$U', 1.9200, 0),
('VES', 'Venezuelan Bolívar', 'Bs.', 0.0023, 0),

-- Other Important Currencies
('TWD', 'Taiwan Dollar', 'NT$', 2.5600, 0),
('AFN', 'Afghan Afghani', '؋', 1.2100, 0),
('ALL', 'Albanian Lek', 'L', 0.8900, 0),
('AMD', 'Armenian Dram', '֏', 0.2100, 0),
('AZN', 'Azerbaijani Manat', '₼', 48.9000, 0),
('GEL', 'Georgian Lari', '₾', 30.8900, 0),
('ISK', 'Icelandic Króna', 'kr', 0.6000, 0)
ON DUPLICATE KEY UPDATE 
  `name` = VALUES(`name`),
  `symbol` = VALUES(`symbol`),
  `exchange_rate_to_inr` = VALUES(`exchange_rate_to_inr`);

-- ============================================
-- 3.3 INSERT SAMPLE VENDORS
-- ============================================

INSERT INTO `vendors` (`name`, `contact_person`, `email`, `phone`, `company_name`, `gst`, `currency_id`) VALUES
('Microsoft Corporation', 'John Smith', 'sales@microsoft.com', '+1-800-642-7676', 'Microsoft Corp', NULL, (SELECT id FROM currencies WHERE code = 'USD' LIMIT 1)),
('Adobe Inc.', 'Sarah Johnson', 'enterprise@adobe.com', '+1-800-833-6687', 'Adobe Systems', NULL, (SELECT id FROM currencies WHERE code = 'USD' LIMIT 1)),
('Oracle Corporation', 'Mike Chen', 'sales@oracle.com', '+1-800-392-2999', 'Oracle Corp', NULL, (SELECT id FROM currencies WHERE code = 'USD' LIMIT 1)),
('SAP SE', 'Hans Mueller', 'contact@sap.com', '+49-800-5872', 'SAP AG', NULL, (SELECT id FROM currencies WHERE code = 'EUR' LIMIT 1)),
('Autodesk Inc.', 'Emily Rodriguez', 'sales@autodesk.com', '+1-415-507-5000', 'Autodesk Inc', NULL, (SELECT id FROM currencies WHERE code = 'USD' LIMIT 1)),
('JetBrains', 'Anna Petrov', 'sales@jetbrains.com', '+1-888-672-1076', 'JetBrains s.r.o.', NULL, (SELECT id FROM currencies WHERE code = 'EUR' LIMIT 1)),
('Atlassian', 'David Wilson', 'sales@atlassian.com', '+1-415-701-1620', 'Atlassian Pty Ltd', NULL, (SELECT id FROM currencies WHERE code = 'AUD' LIMIT 1)),
('Salesforce', 'Jennifer Lee', 'info@salesforce.com', '+1-800-667-6389', 'Salesforce Inc', NULL, (SELECT id FROM currencies WHERE code = 'USD' LIMIT 1))
ON DUPLICATE KEY UPDATE `name` = VALUES(`name`);

-- ============================================
-- COMMON SELECT QUERIES
-- ============================================

-- ============================================
-- 4.1 LICENSE QUERIES
-- ============================================

-- View All Licenses with Client Details
SELECT 
  lp.id,
  lp.tool_name,
  lp.vendor,
  lp.purchase_date,
  lp.expiration_date,
  lp.quantity,
  lp.total_cost,
  lp.currency_code,
  c.name as client_name,
  c.email as client_email,
  c.company_name,
  DATEDIFF(lp.expiration_date, CURDATE()) as days_until_expiry,
  CASE 
    WHEN lp.expiration_date < CURDATE() THEN 'Expired'
    WHEN DATEDIFF(lp.expiration_date, CURDATE()) <= 7 THEN 'Critical'
    WHEN DATEDIFF(lp.expiration_date, CURDATE()) <= 30 THEN 'Warning'
    ELSE 'Active'
  END as status
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
ORDER BY lp.expiration_date ASC;

-- View Licenses Expiring in Next 7 Days
SELECT 
  lp.id,
  lp.tool_name,
  lp.vendor,
  lp.expiration_date,
  c.name as client_name,
  c.email as client_email,
  DATEDIFF(lp.expiration_date, CURDATE()) as days_remaining
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
WHERE lp.expiration_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY)
ORDER BY lp.expiration_date ASC;

-- View Licenses Expiring in Next 30 Days
SELECT 
  lp.id,
  lp.tool_name,
  lp.vendor,
  lp.expiration_date,
  c.name as client_name,
  c.email as client_email,
  DATEDIFF(lp.expiration_date, CURDATE()) as days_remaining
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
WHERE lp.expiration_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY lp.expiration_date ASC;

-- View All Expired Licenses
SELECT 
  lp.id,
  lp.tool_name,
  lp.vendor,
  lp.expiration_date,
  c.name as client_name,
  DATEDIFF(CURDATE(), lp.expiration_date) as days_expired
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
WHERE lp.expiration_date < CURDATE()
ORDER BY lp.expiration_date DESC;

-- ============================================
-- 4.2 CLIENT QUERIES
-- ============================================

-- View All Clients with License Count
SELECT 
  c.id,
  c.name,
  c.email,
  c.company_name,
  c.phone,
  c.address,
  COUNT(lp.id) as total_licenses,
  SUM(CASE WHEN lp.expiration_date >= CURDATE() THEN 1 ELSE 0 END) as active_licenses,
  SUM(CASE WHEN lp.expiration_date < CURDATE() THEN 1 ELSE 0 END) as expired_licenses,
  SUM(lp.total_cost_inr) as total_value_inr
FROM clients c
LEFT JOIN license_purchases lp ON c.id = lp.client_id
GROUP BY c.id
ORDER BY c.name;

-- View Client Details with All Licenses
SELECT 
  c.*,
  lp.tool_name,
  lp.vendor,
  lp.purchase_date,
  lp.expiration_date,
  lp.quantity,
  lp.total_cost,
  lp.currency_code
FROM clients c
LEFT JOIN license_purchases lp ON c.id = lp.client_id
WHERE c.id = 'YOUR_CLIENT_ID_HERE'
ORDER BY lp.expiration_date ASC;

-- ============================================
-- 4.3 DASHBOARD & ANALYTICS QUERIES
-- ============================================

-- Dashboard Statistics
SELECT 
  COUNT(*) as total_licenses,
  SUM(CASE WHEN expiration_date >= CURDATE() THEN 1 ELSE 0 END) as active_licenses,
  SUM(CASE WHEN expiration_date < CURDATE() THEN 1 ELSE 0 END) as expired_licenses,
  SUM(CASE WHEN expiration_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY) THEN 1 ELSE 0 END) as expiring_soon,
  SUM(total_cost_inr) as total_value_inr,
  AVG(total_cost_inr) as avg_license_value
FROM license_purchases;

-- Top 10 Most Expensive Licenses
SELECT 
  lp.tool_name,
  lp.vendor,
  c.name as client_name,
  lp.total_cost_inr,
  lp.currency_code,
  lp.expiration_date
FROM license_purchases lp
LEFT JOIN clients c ON lp.client_id = c.id
ORDER BY lp.total_cost_inr DESC
LIMIT 10;

-- Licenses by Vendor
SELECT 
  vendor,
  COUNT(*) as license_count,
  SUM(total_cost_inr) as total_value_inr,
  AVG(total_cost_inr) as avg_value_inr
FROM license_purchases
GROUP BY vendor
ORDER BY total_value_inr DESC;

-- Monthly License Expiration Forecast (Next 12 Months)
SELECT 
  DATE_FORMAT(expiration_date, '%Y-%m') as month,
  COUNT(*) as licenses_expiring,
  SUM(total_cost_inr) as total_value_inr
FROM license_purchases
WHERE expiration_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 12 MONTH)
GROUP BY DATE_FORMAT(expiration_date, '%Y-%m')
ORDER BY month ASC;

-- ============================================
-- 4.4 CURRENCY QUERIES
-- ============================================

-- View All Currencies
SELECT * FROM currencies ORDER BY is_default DESC, code ASC;

-- View Most Used Currencies
SELECT 
  cur.code,
  cur.name,
  cur.symbol,
  COUNT(lp.id) as usage_count,
  SUM(lp.total_cost) as total_amount
FROM currencies cur
LEFT JOIN license_purchases lp ON cur.code = lp.currency_code
GROUP BY cur.id
ORDER BY usage_count DESC;

-- ============================================
-- 4.5 USER & NOTIFICATION QUERIES
-- ============================================

-- View All Users
SELECT id, email, role, created_at FROM users ORDER BY role, email;

-- View User Notification Settings
SELECT 
  u.email,
  ns.*
FROM users u
LEFT JOIN notification_settings ns ON u.id = ns.user_id
ORDER BY u.email;

-- View Pending Email Notifications
SELECT * FROM email_notifications 
WHERE email_status = 'pending' 
ORDER BY created_at ASC;

-- ============================================
-- 4.6 MAINTENANCE QUERIES
-- ============================================

-- Update Exchange Rates (Example - Update with current rates)
UPDATE currencies SET exchange_rate_to_inr = 83.12 WHERE code = 'USD';
UPDATE currencies SET exchange_rate_to_inr = 90.34 WHERE code = 'EUR';
UPDATE currencies SET exchange_rate_to_inr = 105.67 WHERE code = 'GBP';

-- Delete Old Email Notification Records (older than 90 days)
DELETE FROM email_notifications 
WHERE created_at < DATE_SUB(CURDATE(), INTERVAL 90 DAY);

-- Find Duplicate Licenses (same tool, client, expiration date)
SELECT 
  tool_name,
  client_id,
  expiration_date,
  COUNT(*) as duplicate_count
FROM license_purchases
GROUP BY tool_name, client_id, expiration_date
HAVING COUNT(*) > 1;

-- ============================================
-- BACKUP & RESTORE QUERIES
-- ============================================

-- To backup database (run in terminal):
-- mysqldump -h HOST -u USER -p DATABASE_NAME > backup.sql

-- To restore database (run in terminal):
-- mysql -h HOST -u USER -p DATABASE_NAME < backup.sql

-- ============================================
-- PERFORMANCE OPTIMIZATION
-- ============================================

-- Add indexes for better performance (if not already exists)
CREATE INDEX idx_license_expiration ON license_purchases(expiration_date);
CREATE INDEX idx_license_client ON license_purchases(client_id);
CREATE INDEX idx_client_email ON clients(email);
CREATE INDEX idx_license_vendor ON license_purchases(vendor);
CREATE INDEX idx_license_tool_name ON license_purchases(tool_name);

-- ============================================
-- NOTES FOR USERS
-- ============================================
-- 1. Run STEP 1 first (Create Tables)
-- 2. STEP 2 is optional - Skip if you get foreign key errors
-- 3. Run STEP 3 to insert default data (users, currencies, vendors)
-- 4. Use queries in STEP 4 for daily operations
-- 5. Update exchange rates regularly for accurate reporting
-- 6. Default password for all users: "password" - CHANGE THIS IMMEDIATELY
-- 7. Backup your database regularly!
-- ============================================
