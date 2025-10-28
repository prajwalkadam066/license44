# cPanel Deployment Quick Start 🚀

## What Changed?

Your License Management System is now **cPanel-ready**! Here's what was configured:

### ✅ New Files Created
- **`app.js`** - cPanel entry point (Phusion Passenger compatible)
- **`.htaccess`** - Apache configuration for proper routing
- **`CPANEL_DEPLOYMENT_GUIDE.md`** - Complete deployment instructions

### ✅ Modified Files
- **`server/index.ts`** - Now exports Express app and detects Passenger environment
- **`package.json`** - Added build scripts for cPanel deployment

---

## Quick Deployment Steps

### 1. Build Your Application

```bash
npm run build:cpanel
```

This creates the `dist` folder with your optimized React app.

### 2. Files to Upload to cPanel

Upload these to your cPanel Application Root folder:

```
📦 Your cPanel Folder
├── app.js              ← Entry point
├── .htaccess           ← Apache config
├── package.json        ← Dependencies
├── server/             ← Backend code (entire folder)
├── dist/               ← Built React app (entire folder)
└── node_modules/       ← Install via cPanel or npm install
```

**DO NOT upload:**
- `.git/`
- `.env`
- `node_modules/` (install fresh on server)
- `src/` (already built into dist)

### 3. Setup in cPanel

1. **Go to**: Software → Setup Node.js App
2. **Create Application** with these settings:
   - Node.js Version: 18.x or 20.x
   - Application Mode: **Production**
   - Application Startup File: **app.js**
   - Application URL: Your domain

3. **Click "Run NPM Install"** in the app settings
   - ⚠️ **Important**: Make sure to install ALL dependencies (not just --production)
   - tsx is required in production to run the TypeScript server
   - If using SSH, run: `npm install` (without --production flag)

4. **Add Environment Variables:**
   ```
   NODE_ENV=production
   MYSQL_HOST=localhost
   MYSQL_USER=your_db_user
   MYSQL_PASSWORD=your_db_password
   MYSQL_DATABASE=your_db_name
   ```

5. **Restart the application**

### 4. Test

Visit your domain and you should see your application running!

---

## Common Issues & Fixes

### Issue: "Cannot GET /" Error
**Fix**: Verify `app.js` and `.htaccess` are uploaded correctly. Restart the app.

### Issue: Database Connection Errors
**Fix**: Double-check MySQL credentials in environment variables. Test in phpMyAdmin.

### Issue: 404 on React Routes
**Fix**: Ensure `.htaccess` file is in the root directory with correct configuration.

### Issue: Module Not Found
**Fix**: In cPanel, click "Run NPM Install" or SSH and run `npm install --production`

---

## Important Notes

⚠️ **Never use `app.listen()` with cPanel** - Passenger handles port binding automatically  
⚠️ **Always set `NODE_ENV=production`** in environment variables  
⚠️ **Import your database schema** using the `mysql-queries-FIXED-NO-ERRORS.sql` file  
⚠️ **Update `.htaccess`** to replace `/home/username/` with your actual cPanel username  

---

## For Full Details

Read the complete guide: **[CPANEL_DEPLOYMENT_GUIDE.md](./CPANEL_DEPLOYMENT_GUIDE.md)**

---

## Need Help?

1. Check the application logs in cPanel
2. Review environment variables are correct
3. Test database connection in phpMyAdmin
4. Contact your hosting provider if Node.js isn't available

**Happy Deploying!** 🎉
