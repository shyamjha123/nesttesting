# NestJS Authentication & CRUD API

A complete REST API built with NestJS, Prisma ORM, and MySQL featuring JWT authentication and CRUD operations.

## 🚀 Features

- **JWT Authentication** - Secure login and registration
- **Protected Routes** - JWT-based route protection
- **CRUD Operations** - Complete Create, Read, Update, Delete for Posts
- **MySQL Database** - Powered by Prisma ORM
- **Validation** - Input validation using class-validator
- **TypeScript** - Full type safety
- **Production Ready** - Configured for deployment

## 📋 Prerequisites

- Node.js 18+ 
- MySQL database
- npm or yarn

## 🛠️ Installation

### 1. Clone and Install Dependencies

```bash
# Install dependencies
npm install
```

### 2. Configure Environment Variables

Create a `.env` file in the root directory:

```env
DATABASE_URL="mysql://username:password@host:3306/database_name"
JWT_SECRET="your-super-secret-jwt-key-change-in-production"
JWT_EXPIRATION="7d"
PORT=3000
```

**For Railway/PlanetScale:**
```env
DATABASE_URL="mysql://user:pass@host.railway.app:3306/railway"
```

### 3. Setup Database

```bash
# Generate Prisma Client
npx prisma generate

# Run migrations
npx prisma migrate dev --name init

# (Optional) View your database
npx prisma studio
```

### 4. Run the Application

```bash
# Development
npm run start:dev

# Production build
npm run build
npm run start:prod
```

## 📡 API Endpoints

### Authentication

#### Register User
```http
POST /auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123",
  "name": "John Doe"
}
```

#### Login
```http
POST /auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "user": {
    "id": 1,
    "email": "user@example.com",
    "name": "John Doe"
  },
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

#### Get Profile
```http
GET /auth/profile
Authorization: Bearer {your_token}
```

### Posts (Protected Routes)

All post endpoints require authentication. Include the JWT token in the Authorization header:
```
Authorization: Bearer {your_token}
```

#### Create Post
```http
POST /posts
Authorization: Bearer {token}
Content-Type: application/json

{
  "title": "My First Post",
  "content": "This is the content",
  "published": true
}
```

#### Get All Posts
```http
GET /posts
Authorization: Bearer {token}

# Filter by user
GET /posts?userId=1
```

#### Get Single Post
```http
GET /posts/1
Authorization: Bearer {token}
```

#### Update Post
```http
PATCH /posts/1
Authorization: Bearer {token}
Content-Type: application/json

{
  "title": "Updated Title",
  "published": true
}
```

#### Delete Post
```http
DELETE /posts/1
Authorization: Bearer {token}
```

## 🌐 Free Deployment Options

### Option 1: Railway (Recommended)

**Railway provides free MySQL database + hosting**

1. **Create Railway Account**: [railway.app](https://railway.app)

2. **Install Railway CLI**:
```bash
npm i -g @railway/cli
railway login
```

3. **Initialize Project**:
```bash
railway init
```

4. **Add MySQL Database**:
- Go to Railway Dashboard
- Click "New" → "Database" → "MySQL"
- Copy the DATABASE_URL from the Variables tab

5. **Set Environment Variables**:
```bash
railway variables set DATABASE_URL="mysql://..."
railway variables set JWT_SECRET="your-secret-key"
railway variables set JWT_EXPIRATION="7d"
```

6. **Deploy**:
```bash
# Run migrations
railway run npx prisma migrate deploy

# Deploy application
railway up
```

7. **Get Your URL**:
- Railway will provide a public URL
- Example: `https://your-app.railway.app`

### Option 2: Render + PlanetScale

**Render (Free Web Service) + PlanetScale (Free MySQL)**

#### Setup PlanetScale Database:

1. Sign up at [planetscale.com](https://planetscale.com)
2. Create new database
3. Get connection string (format for Prisma)
4. Copy the `DATABASE_URL`

#### Deploy to Render:

1. Sign up at [render.com](https://render.com)
2. Create new Web Service
3. Connect your Git repository
4. Configure:
   - **Build Command**: `npm install && npx prisma generate && npm run build`
   - **Start Command**: `npx prisma migrate deploy && npm run start:prod`
5. Add Environment Variables:
   - `DATABASE_URL`
   - `JWT_SECRET`
   - `JWT_EXPIRATION`
   - `NODE_ENV=production`

### Option 3: Vercel + PlanetScale

1. Install Vercel CLI:
```bash
npm i -g vercel
```

2. Create `vercel.json`:
```json
{
  "version": 2,
  "builds": [
    {
      "src": "dist/main.js",
      "use": "@vercel/node"
    }
  ],
  "routes": [
    {
      "src": "/(.*)",
      "dest": "dist/main.js"
    }
  ]
}
```

3. Deploy:
```bash
vercel --prod
```

## 🗄️ Database Schema

```prisma
model User {
  id        Int      @id @default(autoincrement())
  email     String   @unique
  password  String
  name      String?
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt
  posts     Post[]
}

model Post {
  id        Int      @id @default(autoincrement())
  title     String
  content   String?
  published Boolean  @default(false)
  authorId  Int
  author    User     @relation(fields: [authorId], references: [id])
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt
}
```

## 🧪 Testing the API

### Using cURL

```bash
# Register
curl -X POST http://localhost:3000/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"password123","name":"Test User"}'

# Login
curl -X POST http://localhost:3000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"password123"}'

# Create Post (replace TOKEN)
curl -X POST http://localhost:3000/posts \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer TOKEN" \
  -d '{"title":"My Post","content":"Content here","published":true}'
```

### Using Postman

1. Import the collection or create requests manually
2. Set up environment variables for `baseUrl` and `token`
3. Use the token from login response in subsequent requests

## 📦 Project Structure

```
nestjs-auth-crud/
├── prisma/
│   └── schema.prisma          # Database schema
├── src/
│   ├── auth/                  # Authentication module
│   │   ├── dto/              # Data transfer objects
│   │   ├── auth.controller.ts
│   │   ├── auth.service.ts
│   │   ├── auth.module.ts
│   │   └── jwt.strategy.ts
│   ├── posts/                 # Posts CRUD module
│   │   ├── dto/
│   │   ├── posts.controller.ts
│   │   ├── posts.service.ts
│   │   └── posts.module.ts
│   ├── prisma/                # Prisma service
│   │   ├── prisma.service.ts
│   │   └── prisma.module.ts
│   ├── common/                # Shared utilities
│   │   ├── guards/           # Auth guards
│   │   └── decorators/       # Custom decorators
│   ├── app.module.ts
│   └── main.ts
├── .env                       # Environment variables
├── package.json
└── tsconfig.json
```

## 🔒 Security Features

- Password hashing with bcrypt
- JWT token authentication
- Protected routes with guards
- Input validation
- SQL injection prevention (Prisma)
- CORS enabled

## 🐛 Troubleshooting

### Database Connection Error
```
Error: P1001: Can't reach database server
```
**Solution**: Check your DATABASE_URL and ensure MySQL is running

### Prisma Client Error
```
Error: Cannot find module '@prisma/client'
```
**Solution**: Run `npx prisma generate`

### JWT Error
```
Error: secretOrPrivateKey must have a value
```
**Solution**: Set JWT_SECRET in your .env file

## 📚 Resources

- [NestJS Documentation](https://docs.nestjs.com)
- [Prisma Documentation](https://www.prisma.io/docs)
- [Railway Documentation](https://docs.railway.app)
- [JWT Best Practices](https://jwt.io/introduction)

## 📝 License

MIT

---

**Built with ❤️ using NestJS, Prisma, and MySQL**
