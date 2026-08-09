#!/bin/bash

# Smart AI Calculator - Installation Script
# This script automates the setup process

echo "🧮 Smart AI Calculator - Installation Script"
echo "=============================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if Node.js is installed
echo "📦 Checking prerequisites..."
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js is not installed${NC}"
    echo "Please install Node.js from https://nodejs.org/"
    exit 1
fi

echo -e "${GREEN}✅ Node.js $(node --version) found${NC}"

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo -e "${RED}❌ npm is not installed${NC}"
    exit 1
fi

echo -e "${GREEN}✅ npm $(npm --version) found${NC}"

# Check if MongoDB is installed
if ! command -v mongod &> /dev/null; then
    echo -e "${YELLOW}⚠️  MongoDB not found${NC}"
    echo "You can:"
    echo "  1. Install MongoDB locally"
    echo "  2. Use MongoDB Atlas (cloud)"
    echo ""
fi

echo ""
echo "📥 Installing dependencies..."
echo ""

# Install backend dependencies
echo "Installing backend dependencies..."
cd backend
npm install
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Backend dependencies installed${NC}"
else
    echo -e "${RED}❌ Failed to install backend dependencies${NC}"
    exit 1
fi

# Install frontend dependencies
echo ""
echo "Installing frontend dependencies..."
cd ../frontend
npm install
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Frontend dependencies installed${NC}"
else
    echo -e "${RED}❌ Failed to install frontend dependencies${NC}"
    exit 1
fi

cd ..

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo ""
    echo "📝 Creating .env file..."
    cat > .env << EOF
PORT=5000
MONGODB_URI=mongodb://localhost:27017/smart-calculator
JWT_SECRET=change_this_secret_key_in_production_$(date +%s)
OPENAI_API_KEY=your_openai_api_key_here
NODE_ENV=development
EOF
    echo -e "${GREEN}✅ .env file created${NC}"
    echo -e "${YELLOW}⚠️  Please update OPENAI_API_KEY in .env file${NC}"
else
    echo -e "${GREEN}✅ .env file already exists${NC}"
fi

# Create temp directory for backend
mkdir -p backend/temp
echo -e "${GREEN}✅ Created temp directory${NC}"

echo ""
echo "=============================================="
echo -e "${GREEN}🎉 Installation Complete!${NC}"
echo "=============================================="
echo ""
echo "📋 Next Steps:"
echo ""
echo "1. Update .env file with your OpenAI API key"
echo "   File location: smart-calculator/.env"
echo ""
echo "2. Start MongoDB:"
echo "   $ mongod"
echo ""
echo "3. Start the backend (in new terminal):"
echo "   $ cd backend && npm run dev"
echo ""
echo "4. Start the frontend (in new terminal):"
echo "   $ cd frontend && npm start"
echo ""
echo "5. Open browser:"
echo "   http://localhost:3000"
echo ""
echo "📚 Documentation:"
echo "   - Quick Start: QUICK_START.md"
echo "   - Full Setup: SETUP.md"
echo "   - Features: FEATURES.md"
echo ""
echo "🆘 Need help? Check SETUP.md for troubleshooting"
echo ""
