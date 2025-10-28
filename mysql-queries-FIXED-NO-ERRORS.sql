-- ============================================
-- LicenseHub Enterprise - MySQL Queries (ERROR-FREE VERSION)
-- Database Management Commands & Queries
-- COMPLETE VERSION - With All Currencies & Sample Data
-- ALL COMMON ERRORS FIXED FOR MYSQL 5.7+ and MySQL 8.0+
-- ============================================

-- ============================================
-- STEP 1: CREATE TABLES WITHOUT FOREIGN KEYS
-- ============================================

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
-- STEP 2: INSERT DEFAULT DATA
-- ============================================

-- ============================================
-- 2.1 INSERT DEFAULT USERS
-- ============================================
-- Password for all users: "password"
-- Password hash: $2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi

INSERT INTO `users` (`id`, `email`, `password`, `role`) 
SELECT * FROM (
  SELECT UUID() as id, 'admin@licensehub.com' as email, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi' as password, 'admin' as role
  UNION ALL
  SELECT UUID(), 'accounts@licensehub.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'accounts'
  UNION ALL
  SELECT UUID(), 'user@licensehub.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user'
) AS new_users
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email = new_users.email);

-- ============================================
-- 2.2 INSERT COMPREHENSIVE CURRENCY LIST
-- ============================================
-- 60+ Major World Currencies with Current Exchange Rates to INR

INSERT INTO `currencies` (`code`, `name`, `symbol`, `exchange_rate_to_inr`, `is_default`)
SELECT * FROM (
  SELECT 'INR' as code, 'Indian Rupee' as name, '₹' as symbol, 1.0000 as exchange_rate_to_inr, 1 as is_default
  UNION ALL SELECT 'USD', 'US Dollar', '$', 83.1200, 0
  UNION ALL SELECT 'EUR', 'Euro', '€', 90.3400, 0
  UNION ALL SELECT 'GBP', 'British Pound Sterling', '£', 105.6700, 0
  UNION ALL SELECT 'JPY', 'Japanese Yen', '¥', 0.5600, 0
  UNION ALL SELECT 'CHF', 'Swiss Franc', 'CHF', 93.4500, 0
  UNION ALL SELECT 'CAD', 'Canadian Dollar', 'C$', 61.5600, 0
  UNION ALL SELECT 'AUD', 'Australian Dollar', 'A$', 54.7800, 0
  UNION ALL SELECT 'NZD', 'New Zealand Dollar', 'NZ$', 50.9800, 0
  UNION ALL SELECT 'CNY', 'Chinese Yuan', '¥', 11.4700, 0
  UNION ALL SELECT 'AED', 'UAE Dirham', 'د.إ', 22.6500, 0
  UNION ALL SELECT 'SAR', 'Saudi Riyal', 'ر.س', 22.1700, 0
  UNION ALL SELECT 'QAR', 'Qatari Riyal', 'ر.ق', 22.8300, 0
  UNION ALL SELECT 'KWD', 'Kuwaiti Dinar', 'د.ك', 270.5400, 0
  UNION ALL SELECT 'BHD', 'Bahraini Dinar', '.د.ب', 220.4500, 0
  UNION ALL SELECT 'OMR', 'Omani Rial', 'ر.ع.', 216.1200, 0
  UNION ALL SELECT 'JOD', 'Jordanian Dinar', 'د.ا', 117.2300, 0
  UNION ALL SELECT 'EGP', 'Egyptian Pound', 'ج.م', 1.6800, 0
  UNION ALL SELECT 'ZAR', 'South African Rand', 'R', 4.5600, 0
  UNION ALL SELECT 'NGN', 'Nigerian Naira', '₦', 0.0540, 0
  UNION ALL SELECT 'KES', 'Kenyan Shilling', 'KSh', 0.6400, 0
  UNION ALL SELECT 'MAD', 'Moroccan Dirham', 'د.م.', 8.3200, 0
  UNION ALL SELECT 'SGD', 'Singapore Dollar', 'S$', 61.8900, 0
  UNION ALL SELECT 'HKD', 'Hong Kong Dollar', 'HK$', 10.6700, 0
  UNION ALL SELECT 'KRW', 'South Korean Won', '₩', 0.0620, 0
  UNION ALL SELECT 'THB', 'Thai Baht', '฿', 2.4100, 0
  UNION ALL SELECT 'MYR', 'Malaysian Ringgit', 'RM', 18.6700, 0
  UNION ALL SELECT 'IDR', 'Indonesian Rupiah', 'Rp', 0.0052, 0
  UNION ALL SELECT 'PHP', 'Philippine Peso', '₱', 1.4500, 0
  UNION ALL SELECT 'VND', 'Vietnamese Dong', '₫', 0.0033, 0
  UNION ALL SELECT 'PKR', 'Pakistani Rupee', '₨', 0.2980, 0
  UNION ALL SELECT 'BDT', 'Bangladeshi Taka', '৳', 0.7600, 0
  UNION ALL SELECT 'LKR', 'Sri Lankan Rupee', '₨', 0.2750, 0
  UNION ALL SELECT 'NPR', 'Nepalese Rupee', '₨', 0.6200, 0
  UNION ALL SELECT 'MMK', 'Myanmar Kyat', 'K', 0.0396, 0
  UNION ALL SELECT 'SEK', 'Swedish Krona', 'kr', 7.8900, 0
  UNION ALL SELECT 'NOK', 'Norwegian Krone', 'kr', 7.6500, 0
  UNION ALL SELECT 'DKK', 'Danish Krone', 'kr', 12.1100, 0
  UNION ALL SELECT 'PLN', 'Polish Złoty', 'zł', 20.8700, 0
  UNION ALL SELECT 'CZK', 'Czech Koruna', 'Kč', 3.6500, 0
  UNION ALL SELECT 'HUF', 'Hungarian Forint', 'Ft', 0.2300, 0
  UNION ALL SELECT 'RON', 'Romanian Leu', 'lei', 18.2300, 0
  UNION ALL SELECT 'BGN', 'Bulgarian Lev', 'лв', 46.1900, 0
  UNION ALL SELECT 'HRK', 'Croatian Kuna', 'kn', 12.0100, 0
  UNION ALL SELECT 'RUB', 'Russian Ruble', '₽', 0.8700, 0
  UNION ALL SELECT 'TRY', 'Turkish Lira', '₺', 2.4500, 0
  UNION ALL SELECT 'UAH', 'Ukrainian Hryvnia', '₴', 2.0100, 0
  UNION ALL SELECT 'ILS', 'Israeli New Shekel', '₪', 22.7800, 0
  UNION ALL SELECT 'MXN', 'Mexican Peso', '$', 4.8700, 0
  UNION ALL SELECT 'BRL', 'Brazilian Real', 'R$', 16.5400, 0
  UNION ALL SELECT 'ARS', 'Argentine Peso', '$', 0.0850, 0
  UNION ALL SELECT 'CLP', 'Chilean Peso', '$', 0.0850, 0
  UNION ALL SELECT 'COP', 'Colombian Peso', '$', 0.0210, 0
  UNION ALL SELECT 'PEN', 'Peruvian Sol', 'S/', 21.8900, 0
  UNION ALL SELECT 'UYU', 'Uruguayan Peso', '$U', 1.9200, 0
  UNION ALL SELECT 'VES', 'Venezuelan Bolívar', 'Bs.', 0.0023, 0
  UNION ALL SELECT 'TWD', 'Taiwan Dollar', 'NT$', 2.5600, 0
  UNION ALL SELECT 'AFN', 'Afghan Afghani', '؋', 1.2100, 0
  UNION ALL SELECT 'ALL', 'Albanian Lek', 'L', 0.8900, 0
  UNION ALL SELECT 'AMD', 'Armenian Dram', '֏', 0.2100, 0
  UNION ALL SELECT 'AZN', 'Azerbaijani Manat', '₼', 48.9000, 0
  UNION ALL SELECT 'GEL', 'Georgian Lari', '₾', 30.8900, 0
  UNION ALL SELECT 'ISK', 'Icelandic Króna', 'kr', 0.6000, 0
) AS new_currencies
WHERE NOT EXISTS (SELECT 1 FROM currencies WHERE code = new_currencies.code);

-- ============================================
-- STEP 3: COMMON SELECT QUERIES
-- ============================================

-- ============================================
-- 3.1 LICENSE QUERIES
-- ============================================

-- View All Licenses with Client Details
-- SELECT 
--   lp.id,
--   lp.tool_name,
--   lp.vendor,
--   lp.purchase_date,
--   lp.expiration_date,
--   lp.quantity,
--   lp.total_cost,
--   lp.currency_code,
--   c.name as client_name,
--   c.email as client_email,
--   c.company_name,
--   DATEDIFF(lp.expiration_date, CURDATE()) as days_until_expiry,
--   CASE 
--     WHEN lp.expiration_date < CURDATE() THEN 'Expired'
--     WHEN DATEDIFF(lp.expiration_date, CURDATE()) <= 7 THEN 'Critical'
--     WHEN DATEDIFF(lp.expiration_date, CURDATE()) <= 30 THEN 'Warning'
--     ELSE 'Active'
--   END as status
-- FROM license_purchases lp
-- LEFT JOIN clients c ON lp.client_id = c.id
-- ORDER BY lp.expiration_date ASC;

-- View Licenses Expiring in Next 7 Days
-- SELECT 
--   lp.id,
--   lp.tool_name,
--   lp.vendor,
--   lp.expiration_date,
--   c.name as client_name,
--   c.email as client_email,
--   DATEDIFF(lp.expiration_date, CURDATE()) as days_remaining
-- FROM license_purchases lp
-- LEFT JOIN clients c ON lp.client_id = c.id
-- WHERE lp.expiration_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY)
-- ORDER BY lp.expiration_date ASC;

-- View Licenses Expiring in Next 30 Days
-- SELECT 
--   lp.id,
--   lp.tool_name,
--   lp.vendor,
--   lp.expiration_date,
--   c.name as client_name,
--   c.email as client_email,
--   DATEDIFF(lp.expiration_date, CURDATE()) as days_remaining
-- FROM license_purchases lp
-- LEFT JOIN clients c ON lp.client_id = c.id
-- WHERE lp.expiration_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
-- ORDER BY lp.expiration_date ASC;

-- View All Expired Licenses
-- SELECT 
--   lp.id,
--   lp.tool_name,
--   lp.vendor,
--   lp.expiration_date,
--   c.name as client_name,
--   DATEDIFF(CURDATE(), lp.expiration_date) as days_expired
-- FROM license_purchases lp
-- LEFT JOIN clients c ON lp.client_id = c.id
-- WHERE lp.expiration_date < CURDATE()
-- ORDER BY lp.expiration_date DESC;

-- ============================================
-- 3.2 CLIENT QUERIES
-- ============================================

-- View All Clients with License Count
-- SELECT 
--   c.id,
--   c.name,
--   c.email,
--   c.company_name,
--   c.phone,
--   c.address,
--   COUNT(lp.id) as total_licenses,
--   SUM(CASE WHEN lp.expiration_date >= CURDATE() THEN 1 ELSE 0 END) as active_licenses,
--   SUM(CASE WHEN lp.expiration_date < CURDATE() THEN 1 ELSE 0 END) as expired_licenses,
--   SUM(lp.total_cost_inr) as total_value_inr
-- FROM clients c
-- LEFT JOIN license_purchases lp ON c.id = lp.client_id
-- GROUP BY c.id
-- ORDER BY c.name;

-- ============================================
-- 3.3 DASHBOARD & ANALYTICS QUERIES
-- ============================================

-- Dashboard Statistics
-- SELECT 
--   COUNT(*) as total_licenses,
--   SUM(CASE WHEN expiration_date >= CURDATE() THEN 1 ELSE 0 END) as active_licenses,
--   SUM(CASE WHEN expiration_date < CURDATE() THEN 1 ELSE 0 END) as expired_licenses,
--   SUM(CASE WHEN expiration_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY) THEN 1 ELSE 0 END) as expiring_soon,
--   SUM(total_cost_inr) as total_value_inr,
--   AVG(total_cost_inr) as avg_license_value
-- FROM license_purchases;

-- ============================================
-- 3.4 CURRENCY QUERIES
-- ============================================

-- View All Currencies
-- SELECT * FROM currencies ORDER BY is_default DESC, code ASC;

-- ============================================
-- 3.5 USER QUERIES
-- ============================================

-- View All Users
-- SELECT id, email, role, created_at FROM users ORDER BY role, email;

-- ============================================
-- STEP 4: UPDATE EXCHANGE RATES (Run periodically)
-- ============================================

-- Update Exchange Rates (Example - Update with current rates)
-- UPDATE currencies SET exchange_rate_to_inr = 83.12 WHERE code = 'USD';
-- UPDATE currencies SET exchange_rate_to_inr = 90.34 WHERE code = 'EUR';
-- UPDATE currencies SET exchange_rate_to_inr = 105.67 WHERE code = 'GBP';

-- ============================================
-- NOTES FOR USERS
-- ============================================
-- 1. Run STEP 1 first (Create Tables) - All tables will be created
-- 2. Run STEP 2 to insert default data (users and 60+ currencies)
-- 3. STEP 3 contains useful SELECT queries (commented out) - Uncomment to use
-- 4. STEP 4 helps you update exchange rates regularly
-- 5. Default password for all users: "password" - CHANGE THIS IMMEDIATELY!
-- 6. All queries are now MySQL 5.7+ and 8.0+ compatible
-- 7. No foreign keys included - app works without them
-- 8. Backup your database regularly!
-- ============================================

-- SUCCESS! Your database is now ready to use.
-- Login credentials:
--   Email: admin@licensehub.com
--   Password: password (PLEASE CHANGE THIS!)
-- ============================================
