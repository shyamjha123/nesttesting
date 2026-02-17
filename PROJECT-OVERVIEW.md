# 🎯 Project Overview

## NestJS Authentication & CRUD API

A production-ready REST API built with modern technologies, featuring JWT authentication, complete CRUD operations, and ready for free deployment.

---

## 🏗️ Tech Stack

- **Framework:** NestJS 10
- **Language:** TypeScript 5
- **ORM:** Prisma 5
- **Database:** MySQL
- **Authentication:** JWT (JSON Web Tokens)
- **Validation:** class-validator & class-transformer
- **Security:** bcrypt password hashing

---

## ✨ Features

### 🔐 Authentication System
- User registration with email validation
- Secure login with JWT tokens
- Password hashing with bcrypt
- Protected routes with JWT guards
- Token-based authentication
- User profile retrieval

### 📝 Posts CRUD
- Create posts (authenticated users only)
- Read all posts or filter by user
- Read single post details
- Update posts (own posts only)
- Delete posts (own posts only)
- Author information included in responses

### 🛡️ Security
- JWT token authentication
- Password hashing (bcrypt with salt rounds)
- Protected routes
- Input validation
- SQL injection prevention (Prisma ORM)
- CORS enabled

### 📦 Database Schema
```
Users Table:
- id (auto-increment)
- email (unique)
- password (hashed)
- name
- timestamps

Posts Table:
- id (auto-increment)
- title
- content
- published (boolean)
- authorId (foreign key to Users)
- timestamps
```

---

## 📁 Project Structure

```
nestjs-auth-crud/
│
├── prisma/
│   └── schema.prisma              # Database schema & models
│
├── src/
│   ├── auth/                      # Authentication module
│   │   ├── dto/                   # Data Transfer Objects
│   │   │   └── auth.dto.ts       # Login & Register DTOs
│   │   ├── auth.controller.ts    # Auth endpoints
│   │   ├── auth.service.ts       # Auth business logic
│   │   ├── auth.module.ts        # Auth module config
│   │   └── jwt.strategy.ts       # JWT validation strategy
│   │
│   ├── posts/                     # Posts CRUD module
│   │   ├── dto/
│   │   │   └── post.dto.ts       # Create & Update DTOs
│   │   ├── posts.controller.ts   # Posts endpoints
│   │   ├── posts.service.ts      # Posts business logic
│   │   └── posts.module.ts       # Posts module config
│   │
│   ├── prisma/                    # Prisma service
│   │   ├── prisma.service.ts     # Database connection
│   │   └── prisma.module.ts      # Prisma module (global)
│   │
│   ├── common/                    # Shared utilities
│   │   ├── guards/
│   │   │   └── jwt-auth.guard.ts # JWT auth guard
│   │   └── decorators/
│   │       └── current-user.decorator.ts # Get current user
│   │
│   ├── app.module.ts              # Root module
│   └── main.ts                    # Application entry point
│
├── .env                           # Environment variables
├── .env.example                   # Environment template
├── package.json                   # Dependencies
├── tsconfig.json                  # TypeScript config
├── nest-cli.json                  # NestJS CLI config
│
├── railway.json                   # Railway deployment config
├── render.yaml                    # Render deployment config
├── vercel.json                    # Vercel deployment config
│
├── README.md                      # Main documentation
├── DEPLOYMENT.md                  # Deployment guide
├── API-TESTING.md                 # API testing guide
└── setup.sh                       # Quick setup script
```

---

## 🚀 Quick Start

### Prerequisites
- Node.js 18 or higher
- MySQL database
- npm or yarn

### Installation

```bash
# 1. Install dependencies
npm install

# 2. Configure environment
cp .env.example .env
# Edit .env with your MySQL credentials

# 3. Generate Prisma Client
npx prisma generate

# 4. Run database migrations
npx prisma migrate dev --name init

# 5. Start development server
npm run start:dev
```

The API will be running at `http://localhost:3000`

---

## 📡 API Endpoints

### Authentication (Public)
```
POST   /auth/register  - Register new user
POST   /auth/login     - Login user
GET    /auth/profile   - Get user profile (requires auth)
```

### Posts (Protected)
```
POST   /posts          - Create post
GET    /posts          - Get all posts
GET    /posts/:id      - Get single post
PATCH  /posts/:id      - Update post
DELETE /posts/:id      - Delete post
```

All post endpoints require `Authorization: Bearer {token}` header.

---

## 🌐 Free Deployment Options

### Option 1: Railway (Recommended)
✅ Free MySQL database included
✅ Easy deployment
✅ Auto-deploy from GitHub
✅ Good performance

**Steps:**
1. Sign up at railway.app
2. Add MySQL database
3. Deploy from GitHub or CLI
4. Set environment variables
5. Run migrations

**Cost:** Free ($5 credit/month)

### Option 2: Render + PlanetScale
✅ Generous free tier
✅ Reliable hosting
✅ Auto-sleep on inactivity (wakes on request)

**Steps:**
1. Create PlanetScale database
2. Deploy to Render
3. Connect database
4. Auto-deploy from GitHub

**Cost:** Free (both services)

### Option 3: Fly.io + PlanetScale
✅ Good performance
✅ Multiple regions
✅ 3 free VMs

**Cost:** Free tier available

See **DEPLOYMENT.md** for detailed instructions.

---

## 🧪 Testing

### Quick Test with cURL

```bash
# Register
curl -X POST http://localhost:3000/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"test123","name":"Test User"}'

# Login (save the token)
curl -X POST http://localhost:3000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"test123"}'

# Create post (use token from login)
curl -X POST http://localhost:3000/posts \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -d '{"title":"My Post","content":"Content here","published":true}'

# Get all posts
curl -X GET http://localhost:3000/posts \
  -H "Authorization: Bearer YOUR_TOKEN"
```

See **API-TESTING.md** for complete testing guide.

---

## 📚 Documentation Files

| File | Description |
|------|-------------|
| **README.md** | Complete project documentation, setup guide, API reference |
| **DEPLOYMENT.md** | Step-by-step deployment guide for Railway, Render, Fly.io |
| **API-TESTING.md** | Complete API testing guide with cURL examples |
| **setup.sh** | Automated setup script |

---

## 🔧 Configuration

### Environment Variables

```env
# Database Connection
DATABASE_URL="mysql://user:password@host:3306/database"

# JWT Configuration
JWT_SECRET="your-secret-key-min-32-chars"
JWT_EXPIRATION="7d"

# Server
PORT=3000
NODE_ENV="development"
```

### Database URL Formats

**Local MySQL:**
```
mysql://root:password@localhost:3306/nestjs_db
```

**Railway:**
```
mysql://root:pass@containers-us-west-xxx.railway.app:6123/railway
```

**PlanetScale:**
```
mysql://user:pass@aws.connect.psdb.cloud/database?sslaccept=strict
```

---

## 🛠️ Available Scripts

```bash
# Development
npm run start:dev          # Start with hot reload
npm run start:debug        # Start in debug mode

# Production
npm run build              # Build for production
npm run start:prod         # Start production server

# Database
npx prisma migrate dev     # Run migrations (development)
npx prisma migrate deploy  # Run migrations (production)
npx prisma studio          # Open database GUI
npx prisma generate        # Generate Prisma Client

# Code Quality
npm run format             # Format code with Prettier
npm run lint               # Lint with ESLint
```

---

## 🎓 Learning Resources

### NestJS
- [Official Documentation](https://docs.nestjs.com)
- [Authentication Guide](https://docs.nestjs.com/security/authentication)
- [Database with Prisma](https://docs.nestjs.com/recipes/prisma)

### Prisma
- [Prisma Documentation](https://www.prisma.io/docs)
- [Schema Reference](https://www.prisma.io/docs/reference/api-reference/prisma-schema-reference)
- [Prisma Client API](https://www.prisma.io/docs/reference/api-reference/prisma-client-reference)

### JWT Authentication
- [JWT Introduction](https://jwt.io/introduction)
- [JWT Best Practices](https://tools.ietf.org/html/rfc8725)

---

## 🔐 Security Considerations

### Production Checklist
- [ ] Change JWT_SECRET to a strong random value
- [ ] Enable HTTPS/SSL
- [ ] Set secure CORS origins
- [ ] Implement rate limiting
- [ ] Add request logging
- [ ] Set up monitoring
- [ ] Regular security updates
- [ ] Database backups
- [ ] Input sanitization
- [ ] Environment variable protection

---

## 🐛 Common Issues & Solutions

### "Cannot find module '@prisma/client'"
```bash
npx prisma generate
```

### "P1001: Can't reach database server"
- Check DATABASE_URL is correct
- Ensure MySQL is running
- Verify network connectivity
- Check firewall settings

### "secretOrPrivateKey must have a value"
- Set JWT_SECRET in .env file
- Ensure .env is loaded (ConfigModule)

### Build fails on deployment
- Run `npx prisma generate` before build
- Ensure all dependencies are in package.json
- Check Node.js version compatibility

---

## 🤝 Contributing

This is a starter template. Feel free to:
- Fork and modify for your needs
- Add new features
- Improve documentation
- Report issues

---

## 📄 License

MIT License - Feel free to use this project for learning or production.

---

## 🎯 Next Steps

After setup, consider adding:
1. **Swagger/OpenAPI** - API documentation
2. **Rate Limiting** - Prevent abuse
3. **Email Verification** - Verify user emails
4. **Password Reset** - Forgot password flow
5. **Refresh Tokens** - Longer sessions
6. **Role-Based Access** - Admin/User roles
7. **File Upload** - Avatar/image uploads
8. **Pagination** - For large datasets
9. **Search & Filters** - Advanced queries
10. **Testing** - Unit and E2E tests

---

## 💡 Tips

1. **Always use environment variables** for secrets
2. **Run migrations** before starting the app
3. **Use Prisma Studio** for database inspection
4. **Test locally** before deploying
5. **Monitor logs** in production
6. **Keep dependencies updated**
7. **Use proper error handling**
8. **Document your changes**

---

**Happy Coding! 🚀**

For questions or issues, refer to:
- README.md for detailed setup
- DEPLOYMENT.md for hosting
- API-TESTING.md for endpoint testing
