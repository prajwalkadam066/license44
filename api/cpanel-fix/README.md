# cPanel Database Fix Scripts

## समस्या (Problem)
Notification Settings पेज पर settings save करते समय 500 error आ रहा है।

## समाधान (Solution)
ये PHP scripts आपके cPanel database में निम्नलिखित issues को fix करेंगे:
1. `notification_settings` table का structure सही करना
2. Default admin user बनाना (अगर कोई user नहीं है)

---

## उपयोग कैसे करें (How to Use)

### विकल्प 1: सभी issues एक साथ Fix करें (Recommended) ✅

**सबसे आसान तरीका - बस एक file चलाएं:**

1. अपने cPanel File Manager में जाएं
2. `public_html/License/api/cpanel-fix/` folder खोलें
3. Browser में इस URL को खोलें:
   ```
   https://cybaemtech.net/License/api/cpanel-fix/fix-all.php
   ```

4. Script चलेगा और सभी issues fix हो जाएंगे
5. Success message मिलने के बाद, security के लिए इस file को delete कर दें

---

### विकल्प 2: Step by Step Fix करें

#### Step 1: Notification Settings Table Fix करें

Browser में खोलें:
```
https://cybaemtech.net/License/api/cpanel-fix/fix-notification-settings.php
```

यह script:
- Old `notification_settings` table को drop करेगा
- नया table सही structure के साथ बनाएगा
- सभी required columns add करेगा (notify_45_days, notify_30_days, etc.)

#### Step 2: Default Admin User बनाएं (अगर कोई user नहीं है)

Browser में खोलें:
```
https://cybaemtech.net/License/api/cpanel-fix/create-default-user.php
```

यह script:
- Check करेगा कि कोई user है या नहीं
- अगर नहीं है तो default admin user बनाएगा

**Default Login Credentials:**
- Email: `admin@licensehub.com`
- Password: `admin123`

⚠️ **Important:** पहली login के बाद password जरूर बदलें!

---

## Files की List

1. **fix-all.php** - सभी issues को एक साथ fix करता है (Recommended)
2. **fix-notification-settings.php** - सिर्फ notification_settings table fix करता है
3. **create-default-user.php** - सिर्फ default user बनाता है

---

## Fix होने के बाद Test करें

1. अपनी LicenseHub website खोलें
2. Login करें (अगर नया user बनाया है तो `admin@licensehub.com` / `admin123` use करें)
3. Settings page पर जाएं
4. Notification settings change करें
5. Save button पर click करें
6. ✅ अब कोई error नहीं आएगा!

---

## Security Notice 🔒

**महत्वपूर्ण:** Fix होने के बाद security के लिए इन files को delete कर दें:
- `api/cpanel-fix/fix-all.php`
- `api/cpanel-fix/fix-notification-settings.php`  
- `api/cpanel-fix/create-default-user.php`

या फिर पूरा `cpanel-fix` folder ही delete कर दें।

---

## अगर कोई Error आए

अगर script चलाते समय error आए तो:

1. Database credentials check करें (file में line 25-29)
2. cPanel में MySQL database access check करें
3. Browser में पूरा error message screenshot लें
4. Help के लिए मुझे बताएं

---

## Technical Details

### Database Changes Made:

**notification_settings table:**
```sql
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
);
```

**Default User:**
- Email: admin@licensehub.com
- Role: admin
- Password: bcrypt hashed 'admin123'
