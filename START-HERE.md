# 🚀 GETTING STARTED - READ THIS FIRST!

## Welcome to Your NestJS Auth & CRUD API!

This is a **complete, production-ready** REST API with authentication and CRUD operations.

---

## ⚡ Quick Start (3 Steps)

### Step 1: Install Dependencies
```bash
cd nestjs-auth-crud
npm install
```

### Step 2: Setup Database
```bash
# Copy environment template
cp .env.example .env

# Edit .env and add your MySQL connection string:
# DATABASE_URL="mysql://username:password@localhost:3306/database_name"
```

### Step 3: Initialize Database & Run
```bash
# Generate Prisma Client
npx prisma generate

# Create database tables
npx prisma migrate dev --name init

# Start the server
npm run start:dev
```

**That's it! API running at http://localhost:3000** 🎉

---

## 🧪 Test It Out

### 1. Register a User
```bash
curl -X POST http://localhost:3000/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"john@test.com","password":"password123","name":"John"}'
```

### 2. Login & Get Token
```bash
curl -X POST http://localhost:3000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"john@test.com","password":"password123"}'
```

Copy the `access_token` from the response!

### 3. Create a Post (use your token)
```bash
curl -X POST http://localhost:3000/posts \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{"title":"Hello World","content":"My first post","published":true}'
```

### 4. Get All Posts
```bash
curl http://localhost:3000/posts \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

---

## 📚 What You Get

✅ **JWT Authentication** - Secure user registration & login
✅ **Protected Routes** - Token-based authorization
✅ **CRUD Operations** - Complete Create/Read/Update/Delete for Posts
✅ **MySQL Database** - Using Prisma ORM
✅ **Input Validation** - Automatic validation of all requests
✅ **TypeScript** - Full type safety
✅ **Production Ready** - Configured for deployment

---

## 📁 Important Files

| File | What It Does |
|------|--------------|
| `README.md` | Complete documentation with all API endpoints |
| `DEPLOYMENT.md` | Deploy to Railway, Render, or Fly.io **FOR FREE** |
| `API-TESTING.md` | Test every endpoint with examples |
| `PROJECT-OVERVIEW.md` | Full project structure and features |
| `.env` | Your configuration (DATABASE_URL, JWT_SECRET, etc.) |
| `src/` | All source code |
| `prisma/schema.prisma` | Database models |

---

## 🌐 Deploy for FREE

Choose one of these platforms (all have free tiers):

### Railway (Easiest) ⭐
- Includes FREE MySQL database
- One-click deploy
- Auto-deploy from GitHub

**Quick Deploy:**
```bash
npm install -g @railway/cli
railway login
railway init
railway up
```

**See DEPLOYMENT.md for complete guide**

### Render + PlanetScale
- Free hosting + Free MySQL
- Auto-deploy from GitHub

### Fly.io + PlanetScale
- Good performance
- Multiple regions

---

## 🔧 Available Commands

```bash
# Development
npm run start:dev       # Hot reload development server
npm run start:debug     # Debug mode

# Production
npm run build          # Build for production
npm run start:prod     # Run production server

# Database
npx prisma studio      # Open visual database editor
npx prisma migrate dev # Run migrations (development)
npx prisma generate    # Generate Prisma Client
```

---

## 🎯 API Endpoints Summary

### Public Endpoints
- `POST /auth/register` - Create account
- `POST /auth/login` - Get JWT token

### Protected Endpoints (Need Token)
- `GET /auth/profile` - Get your profile
- `POST /posts` - Create post
- `GET /posts` - Get all posts
- `GET /posts/:id` - Get one post
- `PATCH /posts/:id` - Update post
- `DELETE /posts/:id` - Delete post

**All protected endpoints need:**
```
Authorization: Bearer YOUR_TOKEN
```

---

## 🗄️ Database Schema

### Users Table
- id, email (unique), password (hashed), name
- One-to-many relationship with Posts

### Posts Table
- id, title, content, published, authorId
- Belongs to User

---

## ❓ Need Help?

### Common Issues

**"Cannot find module @prisma/client"**
```bash
npx prisma generate
```

**"Can't reach database server"**
- Check your DATABASE_URL in .env
- Make sure MySQL is running

**"JWT secret is required"**
- Set JWT_SECRET in .env file

### Get More Help
1. Check **README.md** for detailed documentation
2. Check **API-TESTING.md** for testing examples
3. Check **DEPLOYMENT.md** for deployment help

---

## 🎓 What's Next?

### Learn More:
1. Read through the code in `src/` folder
2. Try modifying the API endpoints
3. Add new features (see suggestions below)

### Suggested Improvements:
- [ ] Add email verification
- [ ] Add password reset
- [ ] Add user roles (admin/user)
- [ ] Add file upload
- [ ] Add pagination
- [ ] Add search functionality
- [ ] Add Swagger documentation
- [ ] Add unit tests

---

## 💡 Pro Tips

1. **Always use environment variables** for secrets
2. **Test locally first** before deploying
3. **Use Prisma Studio** to view your database visually
4. **Read the error messages** - they usually tell you what's wrong
5. **Check the logs** when debugging
6. **Keep your dependencies updated**

---

## 🔐 Security Notes

### Before Production:
- [ ] Change JWT_SECRET to a secure random string
- [ ] Use strong database password
- [ ] Enable HTTPS
- [ ] Set up rate limiting
- [ ] Configure CORS properly
- [ ] Never commit .env file to Git

---

## 📖 Full Documentation

For complete details, see:
- **README.md** - Full API documentation
- **DEPLOYMENT.md** - Deployment guides
- **API-TESTING.md** - API testing guide
- **PROJECT-OVERVIEW.md** - Project structure

---

## 🎉 You're All Set!

Your NestJS API is ready to use. Start building amazing things!

**Questions?** Check the documentation files above.

**Happy Coding! 🚀**

---

### Quick Reference Card

```
Install:     npm install
Setup DB:    npx prisma generate && npx prisma migrate dev
Run:         npm run start:dev
Test:        curl http://localhost:3000/auth/register
Deploy:      See DEPLOYMENT.md
Docs:        README.md
```
