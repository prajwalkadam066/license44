# 🔧 cPanel Notification Settings Fix - Simple Instructions

## समस्या (Problem)
Settings page पर notification settings save करते समय "Failed to save notification settings" error आ रहा था।

## ✅ समाधान (Solution Complete!)

मैंने `api/notification_settings.php` file को fix कर दिया है। अब आपको बस यह file cPanel पर upload करनी है।

---

## 📤 कैसे Upload करें (How to Upload)

### विकल्प 1: Git से Deploy करें (Recommended)
अगर आप Git use करते हैं:
```bash
git pull
```
Latest changes automatically आ जाएंगे।

### विकल्प 2: File Manager से Upload करें
1. cPanel में File Manager खोलें
2. `public_html/License/api/` folder में जाएं
3. `notification_settings.php` file को delete करें (या rename करें backup के लिए)
4. नई `notification_settings.php` file upload करें (इस Replit project से)

---

## 🧪 कैसे Test करें (How to Test)

1. अपनी website खोलें: `https://cybaemtech.net/License/`
2. Login करें
3. **Settings** page पर जाएं
4. कोई भी notification setting change करें (time, days, etc.)
5. **Save** button पर click करें
6. ✅ **Success message** दिखाई देगा - अब कोई error नहीं आएगी!

---

## 🔑 क्या Fix किया गया (What Was Fixed)

### पहले की समस्याएं:
1. ❌ `user_id` INT type था, लेकिन database में VARCHAR(36) UUID format है
2. ❌ Hardcoded `user_id = 1` use हो रहा था जो exist नहीं करता
3. ❌ Table structure match नहीं हो रहा था

### अब Fix हो गया:
1. ✅ `user_id` अब VARCHAR(36) है - UUID support के साथ
2. ✅ Database से actual user ID dynamically fetch होती है
3. ✅ Table structure सही है (notify_45_days, notify_30_days, etc. columns)
4. ✅ Auto-table creation भी सही schema के साथ होता है

---

## ⚠️ महत्वपूर्ण नोट (Important Note)

अगर आपके database में कोई user नहीं है, तो आपको error मिलेगा:
```
"No user found in database. Please create a user account first."
```

**समाधान:** आप `api/cpanel-fix/create-default-user.php` file browser में चला सकते हैं:
```
https://cybaemtech.net/License/api/cpanel-fix/create-default-user.php
```

यह automatically एक default admin user बना देगा:
- Email: `admin@licensehub.com`
- Password: `admin123`

---

## 💡 Quick Steps (सबसे आसान तरीका)

1. नई `api/notification_settings.php` file cPanel पर upload करें
2. Website खोलें और Settings page test करें
3. Done! ✅

---

## 🆘 अगर अब भी Problem हो

अगर अब भी कोई issue आए तो मुझे बताएं:
1. Browser के Developer Tools में Console खोलें (F12 press करें)
2. Error message का screenshot लें
3. मुझे भेजें

---

**Last Updated:** October 28, 2025
**Status:** ✅ Fix Complete - Ready to Deploy
