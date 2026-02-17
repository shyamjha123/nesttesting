# 🧪 API Testing Guide

Complete guide to test all API endpoints using cURL, Postman, or any HTTP client.

## 🔗 Base URL

**Local Development:**
```
http://localhost:3000
```

**Production:**
```
https://your-app.railway.app
https://your-app.onrender.com
```

---

## 🔐 Authentication Endpoints

### 1. Register New User

**Endpoint:** `POST /auth/register`

**Request:**
```bash
curl -X POST http://localhost:3000/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123",
    "name": "John Doe"
  }'
```

**Response (201 Created):**
```json
{
  "user": {
    "id": 1,
    "email": "john@example.com",
    "name": "John Doe",
    "createdAt": "2024-02-16T10:30:00.000Z"
  },
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

**Validation Rules:**
- Email must be valid format
- Password minimum 6 characters
- Email must be unique

---

### 2. Login User

**Endpoint:** `POST /auth/login`

**Request:**
```bash
curl -X POST http://localhost:3000/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

**Response (200 OK):**
```json
{
  "user": {
    "id": 1,
    "email": "john@example.com",
    "name": "John Doe",
    "createdAt": "2024-02-16T10:30:00.000Z"
  },
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

**Error Response (401 Unauthorized):**
```json
{
  "statusCode": 401,
  "message": "Invalid credentials"
}
```

---

### 3. Get User Profile

**Endpoint:** `GET /auth/profile`

**Headers Required:**
```
Authorization: Bearer {your_access_token}
```

**Request:**
```bash
curl -X GET http://localhost:3000/auth/profile \
  -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
```

**Response (200 OK):**
```json
{
  "id": 1,
  "email": "john@example.com",
  "name": "John Doe",
  "createdAt": "2024-02-16T10:30:00.000Z",
  "updatedAt": "2024-02-16T10:30:00.000Z"
}
```

---

## 📝 Posts CRUD Endpoints

**⚠️ All posts endpoints require authentication!**

Add this header to all requests:
```
Authorization: Bearer {your_access_token}
```

---

### 4. Create Post

**Endpoint:** `POST /posts`

**Request:**
```bash
curl -X POST http://localhost:3000/posts \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -d '{
    "title": "My First Blog Post",
    "content": "This is the content of my blog post. It can be very long!",
    "published": true
  }'
```

**Response (201 Created):**
```json
{
  "id": 1,
  "title": "My First Blog Post",
  "content": "This is the content of my blog post. It can be very long!",
  "published": true,
  "authorId": 1,
  "createdAt": "2024-02-16T11:00:00.000Z",
  "updatedAt": "2024-02-16T11:00:00.000Z",
  "author": {
    "id": 1,
    "email": "john@example.com",
    "name": "John Doe"
  }
}
```

**Validation:**
- `title` is required
- `content` is optional
- `published` defaults to false if not provided

---

### 5. Get All Posts

**Endpoint:** `GET /posts`

**Request:**
```bash
curl -X GET http://localhost:3000/posts \
  -H "Authorization: Bearer YOUR_TOKEN"
```

**Optional Query Parameters:**
```bash
# Filter by specific user
curl -X GET "http://localhost:3000/posts?userId=1" \
  -H "Authorization: Bearer YOUR_TOKEN"
```

**Response (200 OK):**
```json
[
  {
    "id": 2,
    "title": "Latest Post",
    "content": "Most recent content",
    "published": true,
    "authorId": 1,
    "createdAt": "2024-02-16T12:00:00.000Z",
    "updatedAt": "2024-02-16T12:00:00.000Z",
    "author": {
      "id": 1,
      "email": "john@example.com",
      "name": "John Doe"
    }
  },
  {
    "id": 1,
    "title": "My First Blog Post",
    "content": "This is the content",
    "published": true,
    "authorId": 1,
    "createdAt": "2024-02-16T11:00:00.000Z",
    "updatedAt": "2024-02-16T11:00:00.000Z",
    "author": {
      "id": 1,
      "email": "john@example.com",
      "name": "John Doe"
    }
  }
]
```

**Note:** Posts are ordered by creation date (newest first)

---

### 6. Get Single Post

**Endpoint:** `GET /posts/:id`

**Request:**
```bash
curl -X GET http://localhost:3000/posts/1 \
  -H "Authorization: Bearer YOUR_TOKEN"
```

**Response (200 OK):**
```json
{
  "id": 1,
  "title": "My First Blog Post",
  "content": "This is the content of my blog post.",
  "published": true,
  "authorId": 1,
  "createdAt": "2024-02-16T11:00:00.000Z",
  "updatedAt": "2024-02-16T11:00:00.000Z",
  "author": {
    "id": 1,
    "email": "john@example.com",
    "name": "John Doe"
  }
}
```

**Error Response (404 Not Found):**
```json
{
  "statusCode": 404,
  "message": "Post with ID 999 not found"
}
```

---

### 7. Update Post

**Endpoint:** `PATCH /posts/:id`

**Request:**
```bash
curl -X PATCH http://localhost:3000/posts/1 \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -d '{
    "title": "Updated Title",
    "content": "Updated content",
    "published": false
  }'
```

**All fields are optional:**
```bash
# Update only title
curl -X PATCH http://localhost:3000/posts/1 \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -d '{"title": "New Title Only"}'

# Update only published status
curl -X PATCH http://localhost:3000/posts/1 \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -d '{"published": true}'
```

**Response (200 OK):**
```json
{
  "id": 1,
  "title": "Updated Title",
  "content": "Updated content",
  "published": false,
  "authorId": 1,
  "createdAt": "2024-02-16T11:00:00.000Z",
  "updatedAt": "2024-02-16T13:00:00.000Z",
  "author": {
    "id": 1,
    "email": "john@example.com",
    "name": "John Doe"
  }
}
```

**Error Response (403 Forbidden):**
```json
{
  "statusCode": 403,
  "message": "You can only update your own posts"
}
```

---

### 8. Delete Post

**Endpoint:** `DELETE /posts/:id`

**Request:**
```bash
curl -X DELETE http://localhost:3000/posts/1 \
  -H "Authorization: Bearer YOUR_TOKEN"
```

**Response (200 OK):**
```json
{
  "message": "Post deleted successfully"
}
```

**Error Responses:**

**404 Not Found:**
```json
{
  "statusCode": 404,
  "message": "Post with ID 999 not found"
}
```

**403 Forbidden:**
```json
{
  "statusCode": 403,
  "message": "You can only delete your own posts"
}
```

---

## 🔄 Complete Testing Flow

Here's a complete flow to test the entire API:

```bash
# 1. Register a new user
TOKEN=$(curl -s -X POST http://localhost:3000/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"test123","name":"Test User"}' \
  | jq -r '.access_token')

echo "Token: $TOKEN"

# 2. Get profile
curl -X GET http://localhost:3000/auth/profile \
  -H "Authorization: Bearer $TOKEN"

# 3. Create a post
POST_ID=$(curl -s -X POST http://localhost:3000/posts \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"title":"Test Post","content":"Test Content","published":true}' \
  | jq -r '.id')

echo "Post ID: $POST_ID"

# 4. Get all posts
curl -X GET http://localhost:3000/posts \
  -H "Authorization: Bearer $TOKEN"

# 5. Get single post
curl -X GET "http://localhost:3000/posts/$POST_ID" \
  -H "Authorization: Bearer $TOKEN"

# 6. Update post
curl -X PATCH "http://localhost:3000/posts/$POST_ID" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"title":"Updated Title"}'

# 7. Delete post
curl -X DELETE "http://localhost:3000/posts/$POST_ID" \
  -H "Authorization: Bearer $TOKEN"
```

---

## 📮 Postman Collection

### Import into Postman:

1. Create new Collection: "NestJS Auth API"
2. Add environment variables:
   - `baseUrl`: `http://localhost:3000`
   - `token`: (will be set automatically)

3. Create requests as documented above

4. For automatic token management, add this to Tests tab in login request:
```javascript
if (pm.response.code === 200) {
    const response = pm.response.json();
    pm.environment.set("token", response.access_token);
}
```

5. Use `{{token}}` in Authorization headers:
```
Bearer {{token}}
```

---

## 🚨 Error Codes Reference

| Status Code | Meaning | Common Cause |
|------------|---------|--------------|
| 200 | OK | Successful GET, PATCH, DELETE |
| 201 | Created | Successful POST (resource created) |
| 400 | Bad Request | Invalid input/validation error |
| 401 | Unauthorized | Missing or invalid token |
| 403 | Forbidden | Trying to modify others' resources |
| 404 | Not Found | Resource doesn't exist |
| 409 | Conflict | Email already exists |
| 500 | Server Error | Something went wrong on server |

---

## 🛡️ Security Testing

### Test Invalid Token
```bash
curl -X GET http://localhost:3000/posts \
  -H "Authorization: Bearer invalid_token_here"
```

**Expected:** 401 Unauthorized

### Test No Token
```bash
curl -X GET http://localhost:3000/posts
```

**Expected:** 401 Unauthorized

### Test Expired Token
Use an old token after JWT_EXPIRATION period

**Expected:** 401 Unauthorized

---

## 📊 Performance Testing

### Using Apache Bench:
```bash
# Install Apache Bench
# macOS: already included
# Ubuntu: apt-get install apache2-utils

# Test login endpoint
ab -n 100 -c 10 -p login.json -T application/json \
  http://localhost:3000/auth/login
```

### Using Artillery:
```bash
npm install -g artillery

# Create artillery.yml
artillery quick --count 10 --num 20 http://localhost:3000/auth/login
```

---

**Happy Testing! 🎉**
