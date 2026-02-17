# 🚀 Deployment Guide

This guide will help you deploy your NestJS API to production for **FREE**.

## 🎯 Recommended: Railway (Easiest All-in-One Solution)

Railway provides both hosting and MySQL database for free.

### Step-by-Step Railway Deployment:

#### 1. Create Railway Account
- Go to [railway.app](https://railway.app)
- Sign up with GitHub (recommended for easy deployment)

#### 2. Create New Project
```bash
# Install Railway CLI
npm install -g @railway/cli

# Login to Railway
railway login

# Initialize your project
railway init
```

#### 3. Add MySQL Database
1. Go to your Railway dashboard
2. Click "New" → "Database" → "MySQL"
3. Railway will provision a MySQL database
4. Go to the MySQL service → "Variables" tab
5. Copy the `DATABASE_URL` (format: mysql://...)

#### 4. Configure Environment Variables
In Railway Dashboard → Your Service → Variables:
```
DATABASE_URL=mysql://root:password@mysql.railway.internal:3306/railway
JWT_SECRET=your-super-secret-key-minimum-32-chars
JWT_EXPIRATION=7d
NODE_ENV=production
```

#### 5. Deploy Your Code

**Option A: Via GitHub (Recommended)**
1. Push your code to GitHub
2. In Railway: New → "Deploy from GitHub repo"
3. Select your repository
4. Railway will auto-deploy

**Option B: Via CLI**
```bash
# From your project directory
railway up
```

#### 6. Run Database Migrations
```bash
# Connect to your Railway project
railway link

# Run migrations
railway run npx prisma migrate deploy
```

#### 7. Get Your Live URL
- Go to Settings → Generate Domain
- Your API will be live at: `https://your-app.railway.app`

---

## 🌟 Alternative: Render + PlanetScale

This combination gives you free hosting (Render) + free MySQL (PlanetScale).

### Part 1: Setup PlanetScale Database

#### 1. Create PlanetScale Account
- Go to [planetscale.com](https://planetscale.com)
- Sign up (free tier includes 1 database)

#### 2. Create Database
```bash
# Install PlanetScale CLI (optional)
brew install planetscale/tap/pscale

# Or use the web interface
```

1. Click "Create database"
2. Name: `nestjs-db`
3. Region: Choose closest to you
4. Click "Create database"

#### 3. Get Connection String
1. Go to your database dashboard
2. Click "Connect"
3. Select "Prisma" from framework dropdown
4. Copy the connection string (format: mysql://...)
5. **Important**: Click "Create password" to generate credentials

**Example PlanetScale URL:**
```
mysql://username:password@aws.connect.psdb.cloud/nestjs-db?sslaccept=strict
```

### Part 2: Deploy to Render

#### 1. Create Render Account
- Go to [render.com](https://render.com)
- Sign up with GitHub

#### 2. Create New Web Service
1. Click "New +" → "Web Service"
2. Connect your GitHub repository
3. Configure:
   - **Name**: `nestjs-auth-api`
   - **Environment**: `Node`
   - **Build Command**: 
   ```bash
   npm install && npx prisma generate && npm run build
   ```
   - **Start Command**: 
   ```bash
   npx prisma migrate deploy && npm run start:prod
   ```

#### 3. Add Environment Variables
In Render Dashboard → Environment:
```
DATABASE_URL=mysql://user:pass@aws.connect.psdb.cloud/nestjs-db?sslaccept=strict
JWT_SECRET=your-super-secret-key-minimum-32-chars
JWT_EXPIRATION=7d
NODE_ENV=production
PORT=3000
```

#### 4. Deploy
- Click "Create Web Service"
- Render will build and deploy automatically
- Your API will be live at: `https://your-app.onrender.com`

#### 5. Setup Auto-Deploy (Optional)
- Render auto-deploys on Git push
- Every push to main branch = automatic deployment

---

## 🔧 Alternative: Fly.io + PlanetScale

Fly.io offers free tier with good performance.

### 1. Install Fly.io CLI
```bash
# macOS/Linux
curl -L https://fly.io/install.sh | sh

# Windows
powershell -Command "iwr https://fly.io/install.ps1 -useb | iex"
```

### 2. Login and Initialize
```bash
fly auth login
fly launch
```

### 3. Configure fly.toml
```toml
app = "your-app-name"

[env]
  PORT = "3000"
  NODE_ENV = "production"

[[services]]
  internal_port = 3000
  protocol = "tcp"

  [[services.ports]]
    handlers = ["http"]
    port = 80

  [[services.ports]]
    handlers = ["tls", "http"]
    port = 443
```

### 4. Set Secrets
```bash
fly secrets set DATABASE_URL="mysql://..." 
fly secrets set JWT_SECRET="your-secret-key"
fly secrets set JWT_EXPIRATION="7d"
```

### 5. Deploy
```bash
fly deploy
```

---

## ✅ Post-Deployment Checklist

After deploying to any platform:

### 1. Test Authentication
```bash
# Register a user
curl -X POST https://your-app.com/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"password123","name":"Test"}'

# Login
curl -X POST https://your-app.com/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"password123"}'
```

### 2. Test CRUD Operations
```bash
# Create a post (use token from login)
curl -X POST https://your-app.com/posts \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -d '{"title":"Test Post","content":"Content","published":true}'

# Get all posts
curl https://your-app.com/posts \
  -H "Authorization: Bearer YOUR_TOKEN"
```

### 3. Check Database Connection
- Login to your database provider
- Verify tables were created: `users`, `posts`
- Check that data is being saved

### 4. Monitor Logs
**Railway:**
```bash
railway logs
```

**Render:**
- Dashboard → Logs tab

**Fly.io:**
```bash
fly logs
```

---

## 🔐 Security Best Practices

### 1. Strong JWT Secret
Generate a strong secret:
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

### 2. Environment Variables
Never commit these to Git:
- DATABASE_URL
- JWT_SECRET
- API keys

### 3. Database Security
- Use SSL connections
- Restrict IP access (if possible)
- Regular backups

### 4. Rate Limiting (Production)
Add to your NestJS app:
```bash
npm install @nestjs/throttler
```

---

## 📊 Free Tier Limits

### Railway
- $5 free credit/month
- 500 hours of usage
- 1GB RAM
- 1GB storage

### Render
- 750 hours/month (1 service)
- Sleeps after 15 min inactivity
- Wakes on request

### PlanetScale
- 1 database
- 5GB storage
- 1 billion row reads/month

### Fly.io
- 3 shared VMs
- 256MB RAM each
- 3GB storage

---

## 🆘 Troubleshooting

### Build Fails
```bash
# Ensure all dependencies are in package.json
npm install
npx prisma generate
npm run build
```

### Database Connection Error
- Verify DATABASE_URL format
- Check if database is active
- Ensure SSL settings match

### App Crashes on Start
- Check logs for errors
- Verify environment variables
- Ensure migrations ran successfully

### 502/503 Errors
- Wait a few minutes (cold start)
- Check platform status page
- Verify build completed successfully

---

## 🎉 You're Live!

Your API is now accessible at:
- Railway: `https://your-app.railway.app`
- Render: `https://your-app.onrender.com`
- Fly.io: `https://your-app.fly.dev`

### Next Steps:
1. Test all endpoints
2. Set up monitoring
3. Configure custom domain (optional)
4. Set up CI/CD pipeline
5. Add API documentation (Swagger)

---

**Need Help?** 
- Railway: [docs.railway.app](https://docs.railway.app)
- Render: [render.com/docs](https://render.com/docs)
- PlanetScale: [planetscale.com/docs](https://planetscale.com/docs)
