# Complete cPanel Deployment Guide for License Management System

This guide will walk you through deploying your License Management System to a cPanel hosting environment.

## Prerequisites

✅ **cPanel hosting with Node.js support** (usually requires VPS, Business, or higher plans)  
✅ **SSH access** (recommended but optional)  
✅ **MySQL database** already created in cPanel  
✅ **Domain or subdomain** configured in cPanel  

---

## Step 1: Prepare Your Application for Deployment

### 1.1 Build the React Frontend

```bash
# Run this command in your local development environment (Replit)
npm run build:cpanel
```

This will create a `dist` folder with your optimized React application.

### 1.2 Verify Required Files

Make sure you have these files ready for upload:
- `app.js` - cPanel entry point
- `server/` - Backend code directory
- `dist/` - Built React frontend (after running build)
- `package.json` - Dependencies list
- `.htaccess` - Apache configuration
- `node_modules/` - (Will be installed on server)

---

## Step 2: Set Up MySQL Database in cPanel

1. **Log into cPanel**
2. Navigate to **MySQL Databases**
3. Either use your existing database or create a new one
4. Note down these credentials:
   - **Database Host** (usually `localhost` or your server IP)
   - **Database Name**
   - **Database Username**
   - **Database Password**

5. **Import your database schema**:
   - Go to **phpMyAdmin**
   - Select your database
   - Click **Import**
   - Upload `mysql-queries-FIXED-NO-ERRORS.sql` file
   - Click **Go**

---

## Step 3: Create Node.js Application in cPanel

### 3.1 Access Node.js Selector

1. Log into **cPanel**
2. Navigate to **Software → Setup Node.js App**
3. Click **Create Application**

### 3.2 Configure Application Settings

Fill in the following details:

| Setting | Value |
|---------|-------|
| **Node.js Version** | 18.x or 20.x (choose latest available) |
| **Application Mode** | Production |
| **Application Root** | `license-management-system` (or your preferred folder name) |
| **Application URL** | Your domain/subdomain (e.g., `licenses.yourdomain.com`) |
| **Application Startup File** | `app.js` |
| **Passenger Log File** | Leave default or specify custom path |

4. Click **Create**

---

## Step 4: Upload Application Files

### Option A: File Manager (Simple Method)

1. Go to **cPanel → File Manager**
2. Navigate to your Application Root folder (e.g., `/home/username/license-management-system`)
3. Upload the following files and folders:
   - `app.js`
   - `package.json`
   - `.htaccess`
   - `server/` folder (entire directory)
   - `dist/` folder (entire built React app)
   - **DON'T upload** `node_modules/`, `.git/`, `.env`

4. Extract if uploaded as ZIP

### Option B: FTP/SFTP (Recommended)

Use FileZilla or similar:

```
Host: ftp.yourdomain.com
Username: your-cpanel-username
Password: your-cpanel-password
Port: 21 (FTP) or 22 (SFTP)
```

Upload to: `/home/username/license-management-system/`

### Option C: SSH/Git (Advanced)

```bash
# Connect via SSH
ssh username@yourdomain.com -p 7822  # Port varies by host

# Navigate to application directory
cd ~/license-management-system

# Clone your repository
git clone https://github.com/yourusername/your-repo.git .

# Or upload files via SCP
scp -r ./* username@yourdomain.com:~/license-management-system/
```

---

## Step 5: Install Dependencies

### Method 1: cPanel Interface (Easiest)

1. Go to **Setup Node.js App**
2. Find your application in the list
3. Click the **pencil icon** (Edit)
4. Scroll down and click **Run NPM Install**
5. Wait for the installation to complete (may take 2-5 minutes)

### Method 2: SSH Terminal

1. In cPanel, open **Terminal** or use SSH
2. Copy the "Enter virtual environment" command from your app details page:

```bash
source /home/username/nodevenv/license-management-system/18/bin/activate && cd ~/license-management-system
```

3. Install dependencies:

```bash
npm install --production
```

---

## Step 6: Configure Environment Variables

1. In **Setup Node.js App**, click **Edit** on your application
2. Scroll to **Environment Variables** section
3. Add the following variables:

| Variable Name | Value | Description |
|--------------|-------|-------------|
| `NODE_ENV` | `production` | Sets production mode |
| `MYSQL_HOST` | `localhost` or your DB host | MySQL server address |
| `MYSQL_USER` | Your database username | MySQL username |
| `MYSQL_PASSWORD` | Your database password | MySQL password |
| `MYSQL_DATABASE` | Your database name | Database name |
| `PORT` | Leave empty | Passenger handles this |

4. Click **Save**

---

## Step 7: Update .htaccess File

Edit your `.htaccess` file and replace these placeholders:

```apache
# Replace 'username' with your actual cPanel username
PassengerAppRoot /home/YOUR_USERNAME/license-management-system

# Replace with correct path if different
# PassengerNodejs /home/YOUR_USERNAME/nodevenv/license-management-system/18/bin/node
```

---

## Step 8: Start the Application

1. In **Setup Node.js App**, find your application
2. Make sure the toggle switch is **ON** (green)
3. Click **Restart** button
4. Wait 10-30 seconds for the app to initialize

---

## Step 9: Test Your Application

1. Visit your Application URL (e.g., `https://licenses.yourdomain.com`)
2. You should see the login page
3. Try logging in with your credentials
4. Check if data loads properly

### If you get errors:

- Check the **Error Log** in cPanel Node.js App section
- Verify environment variables are set correctly
- Ensure database credentials are correct
- Check file permissions (should be 644 for files, 755 for directories)

---

## Troubleshooting Common Issues

### Issue 1: "Cannot GET /" or 404 Errors

**Solution:**
1. Verify `app.js` exists and exports the app correctly
2. Check `.htaccess` file is in the root directory
3. Restart the application in cPanel

### Issue 2: "Failed to create license purchase" or Database Errors

**Solution:**
1. Verify MySQL credentials in Environment Variables
2. Test database connection in phpMyAdmin
3. Ensure database schema is imported correctly
4. Check error logs for specific SQL errors

### Issue 3: Application Not Starting

**Solution:**
1. Check Application Logs in cPanel
2. Verify Node.js version compatibility (18.x or 20.x recommended)
3. Ensure all dependencies installed: `npm install --production`
4. Check `app.js` startup file path is correct

### Issue 4: "Module not found" Errors

**Solution:**
```bash
# SSH into server
source /home/username/nodevenv/license-management-system/18/bin/activate
cd ~/license-management-system

# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install --production
```

### Issue 5: React Routes Not Working (404 on refresh)

**Solution:**
1. Verify `.htaccess` file is properly configured
2. Ensure `dist/` folder is uploaded completely
3. Check that `PassengerEnabled on` is set

### Issue 6: Static Files Not Loading

**Solution:**
1. Verify `dist/` folder contains all built files
2. Check file permissions: `chmod 644 dist/*`
3. Rebuild frontend: `npm run build:cpanel`

---

## Updating Your Application

### When You Make Code Changes:

1. **Rebuild React frontend** (if frontend changed):
   ```bash
   npm run build:cpanel
   ```

2. **Upload changed files**:
   - Upload modified files via File Manager/FTP
   - If backend changed: upload `server/` files
   - If frontend changed: upload new `dist/` folder

3. **Restart application**:
   - Go to cPanel → Setup Node.js App
   - Click **Restart** on your application

### Quick Restart Methods:

**Method 1: cPanel Interface**
- Setup Node.js App → Click Restart

**Method 2: SSH**
```bash
mkdir -p ~/license-management-system/tmp
touch ~/license-management-system/tmp/restart.txt
```

---

## Performance Optimization

### 1. Enable Gzip Compression

Add to `.htaccess`:
```apache
<IfModule mod_deflate.c>
    AddOutputFilterByType DEFLATE text/html text/plain text/xml text/css text/javascript application/javascript application/json
</IfModule>
```

### 2. Set Cache Headers

Add to `.htaccess`:
```apache
<IfModule mod_expires.c>
    ExpiresActive On
    ExpiresByType image/jpg "access plus 1 year"
    ExpiresByType image/jpeg "access plus 1 year"
    ExpiresByType image/gif "access plus 1 year"
    ExpiresByType image/png "access plus 1 year"
    ExpiresByType text/css "access plus 1 month"
    ExpiresByType application/javascript "access plus 1 month"
</IfModule>
```

### 3. Monitor Resource Usage

- Check CPU/Memory usage in cPanel
- Review Application Logs regularly
- Set up uptime monitoring

---

## Security Best Practices

1. **Never commit** `.env` files to version control
2. **Use strong passwords** for database and cPanel
3. **Keep Node.js updated** via cPanel selector
4. **Regular backups** of database and files
5. **Monitor error logs** for suspicious activity
6. **Use HTTPS** (enable SSL in cPanel)

---

## Maintenance Checklist

### Weekly:
- [ ] Check application error logs
- [ ] Verify database backups
- [ ] Test critical functionality

### Monthly:
- [ ] Update dependencies: `npm update`
- [ ] Review security advisories: `npm audit`
- [ ] Check Node.js version updates

### As Needed:
- [ ] Scale resources if usage increases
- [ ] Optimize database queries
- [ ] Clear old log files

---

## Support Resources

- **cPanel Documentation**: Check your hosting provider's knowledge base
- **Passenger Docs**: https://www.phusionpassenger.com/
- **Node.js Compatibility**: Verify with your hosting provider
- **Database Issues**: Use phpMyAdmin in cPanel for debugging

---

## Quick Reference Commands

### SSH Access:
```bash
# Connect to server
ssh username@yourdomain.com -p 7822

# Activate Node.js environment
source /home/username/nodevenv/license-management-system/18/bin/activate

# Navigate to app
cd ~/license-management-system

# Install dependencies
npm install --production

# View logs
tail -f ~/nodevenv/license-management-system/18/passenger.log

# Restart application
touch tmp/restart.txt
```

### File Permissions:
```bash
# Set correct permissions
chmod 755 ~/license-management-system
chmod 644 ~/license-management-system/.htaccess
chmod 644 ~/license-management-system/app.js
chmod -R 755 ~/license-management-system/server
chmod -R 755 ~/license-management-system/dist
```

---

## Success Indicators

Your deployment is successful when:

✅ Application URL loads without errors  
✅ Login page appears correctly  
✅ You can log in with valid credentials  
✅ Dashboard displays data from MySQL  
✅ You can create/edit licenses  
✅ All pages load without 404 errors  
✅ No errors in Application Logs  

---

## Still Having Issues?

If you continue to experience problems:

1. **Check the logs** in cPanel → Setup Node.js App → View Logs
2. **Verify all environment variables** are set correctly
3. **Test database connection** via phpMyAdmin
4. **Contact your hosting provider** if Node.js selector isn't available
5. **Review this guide** step-by-step to ensure nothing was missed

---

**Last Updated**: October 2025  
**Compatible with**: cPanel 108+, Node.js 18.x/20.x, Passenger 6.x

Good luck with your deployment! 🚀
