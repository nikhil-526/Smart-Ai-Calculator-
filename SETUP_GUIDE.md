# 🚀 Smart Calculator - Complete Setup Guide

Step-by-step guide for setting up the Smart Calculator application from scratch.

## 📑 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Installation](#installation)
3. [Configuration](#configuration)
4. [Running the Application](#running-the-application)
5. [Verification](#verification)
6. [Troubleshooting](#troubleshooting)
7. [Optional Features](#optional-features)

---

## 1. Prerequisites

### Required Software

#### Node.js and npm
- **Version**: Node.js v14.0.0 or higher
- **Download**: https://nodejs.org/
- **Verify installation**:
  \`\`\`bash
  node --version
  npm --version
  \`\`\`

#### MongoDB
- **Version**: MongoDB v4.4 or higher
- **Download**: https://www.mongodb.com/try/download/community

**Windows Installation**:
1. Download MongoDB Community Server
2. Run installer (choose "Complete" installation)
3. Install MongoDB as a Windows Service
4. MongoDB Compass (GUI) will be installed automatically

**Verify MongoDB**:
\`\`\`bash
# Check if MongoDB service is running
# Windows: Open Services (services.msc) and look for "MongoDB Server"

# Or connect via MongoDB Compass to localhost:27017
\`\`\`

### Optional (For AI Features)
- **OpenAI API Key**: Sign up at https://platform.openai.com/

---

## 2. Installation

### Step 1: Get the Code

\`\`\`bash
# If cloning from Git
git clone <repository-url>
cd smart-calculator

# Or if you have the ZIP file, extract it and navigate to the folder
cd smart-calculator
\`\`\`

### Step 2: Install Backend Dependencies

\`\`\`bash
cd backend
npm install
\`\`\`

**Expected Output**: Installation of ~20-30 packages including Express, Mongoose, etc.

### Step 3: Install Frontend Dependencies

Open a **new terminal** window:

\`\`\`bash
cd frontend
npm install
\`\`\`

**Expected Output**: Installation of React and related packages (may take 2-3 minutes)

---

## 3. Configuration

### Backend Configuration

1. **Create Environment File**:
   \`\`\`bash
   cd backend
   copy .env.example .env
   \`\`\`

2. **Edit `.env` file** (use Notepad, VS Code, or any text editor):

   \`\`\`env
   # Server Configuration
   PORT=5000
   NODE_ENV=development

   # Database Configuration
   MONGODB_URI=mongodb://localhost:27017/smart-calculator

   # JWT Secret (IMPORTANT: Generate a secure secret)
   JWT_SECRET=your_secure_random_string_here_at_least_32_characters_long

   # OpenAI API Key (Optional - leave blank if not using AI features)
   OPENAI_API_KEY=your_openai_api_key_here

   # CORS Configuration
   ALLOWED_ORIGINS=http://localhost:3000

   # Rate Limiting
   RATE_LIMIT_WINDOW_MS=900000
   RATE_LIMIT_MAX_REQUESTS=100
   \`\`\`

3. **Generate Secure JWT Secret** (Important for Security):

   Option A - Using Node.js:
   \`\`\`bash
   node -e "console.log(require('crypto').randomBytes(64).toString('hex'))"
   \`\`\`

   Option B - Use a random string generator online (minimum 32 characters)

   Copy the generated string and paste it as `JWT_SECRET` in your `.env` file.

4. **OpenAI API Key** (Optional):
   - Sign up at https://platform.openai.com/
   - Go to API Keys section
   - Create new secret key
   - Copy and paste into `.env` file
   - If skipped, AI features will show a friendly message

### Frontend Configuration

The frontend works out of the box! It automatically connects to `http://localhost:5000`.

If you need to change the backend URL, edit:
`frontend/src/services/api.js`

---

## 4. Running the Application

### Option A: Run Both Servers Separately (Recommended)

#### Terminal 1 - Backend:
\`\`\`bash
cd backend
npm start
\`\`\`

**Expected Output**:
\`\`\`
==================================================
🚀 Smart Calculator Backend
==================================================
📍 Server: http://localhost:5000
🌍 Environment: development
✅ Status: Running
==================================================
✅ MongoDB Connected: localhost
✅ Environment variables validated successfully
\`\`\`

#### Terminal 2 - Frontend:
\`\`\`bash
cd frontend
npm start
\`\`\`

**Expected Output**:
- Browser will automatically open
- Navigate to `http://localhost:3000`
- React development server starts
- Hot reload enabled

### Option B: Development Mode with Auto-Restart

For backend development with automatic restart on file changes:

\`\`\`bash
cd backend
npm run dev
\`\`\`

---

## 5. Verification

### ✅ Checklist

1. **Backend Health Check**:
   - Open browser: http://localhost:5000/health
   - Should see: `{"success":true,"message":"Smart Calculator API is running",...}`

2. **Frontend Loading**:
   - Open browser: http://localhost:3000
   - Should see the calculator interface

3. **Test Basic Calculation**:
   - Click some numbers and operators
   - Press `=`
   - Should see result

4. **Test Registration**:
   - Click "Login/Register"
   - Create a new account
   - Should redirect to calculator

5. **Test History** (After login):
   - Make a calculation
   - Click "History" button
   - Should see saved calculations

### 🧪 API Testing

Test backend endpoints using any API client (Postman, Insomnia, or browser):

\`\`\`bash
# Health Check
GET http://localhost:5000/health

# Register User
POST http://localhost:5000/api/auth/register
Content-Type: application/json

{
  "name": "Test User",
  "email": "test@example.com",
  "password": "password123"
}

# Calculate
POST http://localhost:5000/api/calc/calculate
Content-Type: application/json

{
  "expression": "2 + 2"
}
\`\`\`

---

## 6. Troubleshooting

### Problem: MongoDB Connection Error

**Error**: `MongoNetworkError: connect ECONNREFUSED`

**Solutions**:
1. Verify MongoDB is running:
   - Windows: Check Services (`services.msc`) for "MongoDB Server"
   - Status should be "Running"

2. Try connecting with MongoDB Compass:
   - Open MongoDB Compass
   - Connect to: `mongodb://localhost:27017`
   - Should connect successfully

3. Start MongoDB manually (if not running as service):
   \`\`\`bash
   # Windows
   "C:\Program Files\MongoDB\Server\6.0\bin\mongod.exe" --dbpath="C:\data\db"
   \`\`\`

4. Check `.env` file:
   - Ensure `MONGODB_URI=mongodb://localhost:27017/smart-calculator`

### Problem: Port Already in Use

**Error**: `Error: listen EADDRINUSE: address already in use :::5000`

**Solutions**:
1. Change backend port:
   - Edit `backend/.env`
   - Set `PORT=5001` (or any available port)
   - Restart backend

2. Or kill the process using the port:
   \`\`\`bash
   # Windows
   netstat -ano | findstr :5000
   taskkill /PID <PID_NUMBER> /F
   \`\`\`

### Problem: Environment Variables Not Loading

**Error**: `Missing required environment variables`

**Solutions**:
1. Verify `.env` file exists in `backend/` folder
2. Check file is named exactly `.env` (not `.env.txt`)
3. Ensure no spaces around `=` sign
4. Restart the backend server

### Problem: OpenAI API Error

**Error**: `Invalid API key` or `Rate limit exceeded`

**Solutions**:
1. Verify API key in `.env` file
2. Check billing and quota at https://platform.openai.com/account/usage
3. AI features will work with graceful fallback if key is missing

### Problem: Frontend Can't Connect to Backend

**Error**: `Network Error` or CORS errors

**Solutions**:
1. Verify backend is running (`http://localhost:5000/health`)
2. Check `ALLOWED_ORIGINS` in `backend/.env`
3. Clear browser cache
4. Try in incognito/private mode

### Problem: npm install Fails

**Error**: Various dependency errors

**Solutions**:
\`\`\`bash
# Clear npm cache
npm cache clean --force

# Delete node_modules and reinstall
rm -rf node_modules package-lock.json
npm install

# If on Windows and sharp installation fails:
npm install --global windows-build-tools
npm install
\`\`\`

---

## 7. Optional Features

### Enable OpenAI AI Features

1. Get API key from https://platform.openai.com/
2. Add to `backend/.env`:
   \`\`\`
   OPENAI_API_KEY=sk-...your-key-here
   \`\`\`
3. Restart backend
4. AI Chat and Tutor features will be enabled

### Install Additional Dependencies (If Needed)

\`\`\`bash
# Backend
cd backend
npm install openai  # If not already installed

# Frontend
cd frontend
npm install prop-types  # For PropTypes validation
\`\`\`

### MongoDB GUI (Optional but Recommended)

- **MongoDB Compass**: Comes with MongoDB installation
- Connect to: `mongodb://localhost:27017`
- View databases, collections, and documents visually

---

## 🎉 Success!

If you've completed all steps and verification checks pass, your Smart Calculator is ready to use!

### Next Steps:
- Explore all calculator modes (Basic, Scientific, Graph, etc.)
- Try AI features (if OpenAI key configured)
- Test image upload (OCR) feature
- Customize themes
- Check keyboard shortcuts (Ctrl+H for history, Ctrl+T for theme)

### Development Tips:
- Backend logs appear in Terminal 1
- Frontend logs appear in browser console (F12)
- Changes to frontend auto-reload
- Changes to backend require restart (or use `npm run dev`)

---

## 📞 Need Help?

If you encounter issues not covered here:
1. Check the main [README.md](./README.md)
2. Review [API Documentation](./docs/API.md)
3. Open an issue on GitHub
4. Contact support: your-email@example.com

---

**Happy Calculating! 🚀**
