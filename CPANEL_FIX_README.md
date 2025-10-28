# cPanel API Connection Fix - CRITICAL UPDATE 🔧

## Problem Solved

Your application was trying to connect to `localhost:5001` instead of the actual API endpoints on cPanel. This has been fixed!

## What Was Changed

### 1. Fixed API Configuration (`src/config/index.ts`)
- **Before**: Hardcoded URLs for specific domains
- **After**: Uses relative `/api` path that works on ANY domain

### 2. Fixed API Client (`src/lib/api.ts`)
- **Before**: Added `.php` extensions (thinking it was a PHP backend)
- **After**: Correctly uses Node.js Express API endpoints without extensions

### 3. Rebuilt Application
- New production build created in `dist/` folder with fixed configurations

---

## How to Deploy the Fixed Version to cPanel

### Step 1: Delete Old Files from cPanel

1. Log into **cPanel File Manager**
2. Navigate to your application folder (e.g., `/home/username/license-management-system/`)
3. **DELETE** the old `dist/` folder
4. Keep: `app.js`, `server/`, `package.json`, `.htaccess`

### Step 2: Upload New Build

1. **Download** the new `dist` folder from this Replit project
2. **Upload** it to your cPanel application folder
3. Extract if uploaded as ZIP

### Step 3: Restart cPanel Application

1. Go to **cPanel → Setup Node.js App**
2. Find your License Management System application
3. Click **"Restart"**

### Step 4: Test

1. Open your application URL (e.g., `https://cybaemtech.net`)
2. Try creating a new license
3. It should work without "Failed to fetch" errors!

---

## Alternative: Complete Redeployment (Recommended)

If you want to ensure everything is fresh:

### 1. Build Fresh
Already done! The `dist/` folder is ready.

### 2. Upload Everything
```
📦 Your cPanel Folder
├── app.js              ← cPanel entry point
├── .htaccess           ← Apache config
├── package.json        ← Dependencies
├── server/             ← Backend code (entire folder)
└── dist/               ← NEW FIXED React build (entire folder)
```

### 3. In cPanel Node.js App Manager
1. **Environment Variables** - Verify these are set:
   ```
   NODE_ENV=production
   MYSQL_HOST=localhost (or your DB host)
   MYSQL_USER=your_db_username
   MYSQL_PASSWORD=your_db_password
   MYSQL_DATABASE=your_db_name
   ```

2. **Restart** the application

---

## Why This Fixes Your Error

### Before Fix:
```javascript
// Trying to connect to localhost (wrong!)
API URL: https://cybaemtech.net/...
Request: localhost:5001/License/api/licenses ❌
Result: ERR_CONNECTION_REFUSED
```

### After Fix:
```javascript
// Using relative path (correct!)
API URL: /api
Request: https://cybaemtech.net/api/licenses ✅
Result: Success! License created
```

---

## Technical Details

The issue was in the frontend build. It was configured to use:
- **Development**: `localhost:5001` endpoints
- **Production**: Hardcoded `cybaemtech.net` URLs

Now it uses:
- **All Environments**: Relative `/api` paths
- Works on **any domain** (cybaemtech.net, your-domain.com, etc.)
- Node.js backend serves both frontend AND API together

---

## Verification Steps

After deploying the fix, check your browser console (F12):

### You should see:
```
✅ API Configuration: {baseUrl: "/api", isProduction: true}
✅ POST /api/licenses - Status: 200 OK
✅ License created successfully
```

### You should NOT see:
```
❌ Failed to load resource: net::ERR_CONNECTION_REFUSED
❌ localhost:5001...
```

---

## Need Help?

If you still see errors after deployment:

1. **Check Application Logs** in cPanel → Node.js App → View Logs
2. **Verify Environment Variables** are set correctly
3. **Check Database Connection** in phpMyAdmin
4. **Clear Browser Cache** and refresh

---

## Summary

✅ API configuration fixed to use relative paths  
✅ Production build created with correct settings  
✅ Works on any domain, not just hardcoded ones  
✅ Ready to deploy to cPanel  

**Just upload the new `dist/` folder and restart your app!** 🚀
