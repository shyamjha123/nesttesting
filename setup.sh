#!/bin/bash

echo "🚀 NestJS Auth & CRUD API - Quick Setup"
echo "========================================"
echo ""

# Check if .env exists
if [ ! -f .env ]; then
    echo "⚠️  No .env file found. Creating from template..."
    cp .env.example .env
    echo "✅ Created .env file"
    echo "⚠️  IMPORTANT: Update DATABASE_URL in .env file with your MySQL credentials!"
    echo ""
fi

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Generate Prisma Client
echo "🔧 Generating Prisma Client..."
npx prisma generate

echo ""
echo "✅ Setup complete!"
echo ""
echo "📋 Next steps:"
echo "1. Update DATABASE_URL in .env file with your MySQL credentials"
echo "2. Run: npx prisma migrate dev --name init"
echo "3. Run: npm run start:dev"
echo ""
echo "📚 Documentation:"
echo "- README.md - Project overview and API documentation"
echo "- DEPLOYMENT.md - Deployment guide for free hosting"
echo "- API-TESTING.md - Complete API testing guide"
echo ""
