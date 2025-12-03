# Render Deployment Guide

## ✅ Pre-Deployment Checklist

Your Django blog is **ready for Render deployment**!

### Files Configured:
- ✅ `requirements.txt` - Updated with all dependencies
- ✅ `Procfile` - Web server configuration
- ✅ `build.sh` - Build script for Render
- ✅ `runtime.txt` - Python 3.12.0 specified
- ✅ `settings.py` - Production-ready settings
- ✅ `.gitignore` - Prevents sensitive files from being committed
- ✅ Virtual environment activated and packages installed

---

## 🚀 Deploy to Render (Step by Step)

### Step 1: Push to GitHub

```bash
# Initialize git (if not already done)
git init

# Add all files
git add .

# Commit
git commit -m "Ready for Render deployment"

# Create main branch
git branch -M main

# Add your GitHub repository
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

# Push
git push -u origin main
```

### Step 2: Create Web Service on Render

1. Go to [https://render.com](https://render.com)
2. Sign up or log in
3. Click **"New +"** → **"Web Service"**
4. Connect your GitHub account and select your repository

### Step 3: Configure Service

**Basic Settings:**
- **Name:** `takibs-blog` (or your preferred name)
- **Region:** Choose closest to you
- **Branch:** `main`
- **Runtime:** `Python 3`

**Build & Deploy Settings:**
- **Build Command:** `./build.sh`
- **Start Command:** Leave as default (Render will use Procfile)

### Step 4: Environment Variables

Click **"Advanced"** and add these environment variables:

| Key | Value | Notes |
|-----|-------|-------|
| `SECRET_KEY` | Generate new secret key | See below for generation |
| `DEBUG` | `False` | Never True in production |
| `PYTHON_VERSION` | `3.12.0` | Matches runtime.txt |

**Generate a Secret Key:**
Run this in your terminal:
```bash
python -c "import secrets; print(secrets.token_urlsafe(50))"
```
Copy the output and use it as your SECRET_KEY.

### Step 5: Deploy

1. Click **"Create Web Service"**
2. Render will automatically:
   - Install dependencies from `requirements.txt`
   - Run `build.sh` (collectstatic and migrate)
   - Start your app with gunicorn

3. Wait for deployment to complete (3-5 minutes)
4. Your app will be live at: `https://YOUR_APP_NAME.onrender.com`

---

## 🗄️ Optional: Add PostgreSQL Database

### Free PostgreSQL on Render:

1. In Render dashboard, click **"New +"** → **"PostgreSQL"**
2. Name it: `takibs-blog-db`
3. Select **Free** tier
4. Click **"Create Database"**
5. Copy the **Internal Database URL**
6. Go back to your Web Service → **Environment**
7. Add new variable:
   - **Key:** `DATABASE_URL`
   - **Value:** (paste the Internal Database URL)
8. Save and your app will redeploy

---

## 🧪 Testing Your Deployment

After deployment completes:

1. Visit your Render URL
2. Test the blog functionality
3. Access admin panel: `https://YOUR_APP.onrender.com/admin`

### Create Superuser (After First Deployment):

1. In Render dashboard, go to your Web Service
2. Click **"Shell"** tab
3. Run:
   ```bash
   cd blogged
   python manage.py createsuperuser
   ```
4. Follow prompts to create admin account

---

## 📝 Post-Deployment

### Update ALLOWED_HOSTS (Recommended):

After deployment, update your `settings.py`:

```python
ALLOWED_HOSTS = ['.onrender.com', 'YOUR_APP_NAME.onrender.com']
```

Commit and push to trigger redeployment.

### Monitor Your App:

- Check logs in Render dashboard under **"Logs"** tab
- Monitor performance under **"Metrics"** tab
- Free tier sleeps after 15 min of inactivity (wakes on request)

---

## 🆘 Troubleshooting

**Build fails?**
- Check logs in Render dashboard
- Verify all dependencies in `requirements.txt`

**App crashes?**
- Check if SECRET_KEY is set
- Verify DEBUG=False
- Check logs for error messages

**Static files not loading?**
- Ensure `build.sh` ran collectstatic
- Check WhiteNoise is in MIDDLEWARE

**Database errors?**
- Verify DATABASE_URL is set correctly
- Check migrations ran during build

---

## 🎉 Success!

Your blog is now live on Render! Share your URL and start blogging!

**Next Steps:**
- Set up custom domain (Render docs)
- Add SSL certificate (automatic on Render)
- Configure email backend for password resets
- Set up monitoring and alerts

**Need help?** Check Render documentation: https://docs.render.com
