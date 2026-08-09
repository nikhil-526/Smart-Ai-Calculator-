# 🚀 Smart AI Calculator - Complete Setup Guide

## Quick Start (5 Minutes)

### Step 1: Install Dependencies

```bash
# Install backend dependencies
cd smart-calculator/backend
npm install

# Install frontend dependencies
cd ../frontend
npm install
```

### Step 2: Setup MongoDB

**Option A: Local MongoDB**
```bash
# Install MongoDB (if not installed)
# Windows: Download from https://www.mongodb.com/try/download/community
# Mac: brew install mongodb-community
# Linux: sudo apt-get install mongodb

# Start MongoDB
mongod
```

**Option B: MongoDB Atlas (Cloud)**
1. Go to https://www.mongodb.com/cloud/atlas
2. Create free account
3. Create cluster
4. Get connection string
5. Use in .env file

### Step 3: Get OpenAI API Key

1. Go to https://platform.openai.com/
2. Sign up or login
3. Navigate to API Keys
4. Create new secret key
5. Copy the key

### Step 4: Configure Environment

Create `.env` file in `smart-calculator/` directory:

```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/smart-calculator
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
OPENAI_API_KEY=sk-your-openai-api-key-here
NODE_ENV=development
```

### Step 5: Start the Application

**Terminal 1 - Backend:**
```bash
cd smart-calculator/backend
npm run dev
```

**Terminal 2 - Frontend:**
```bash
cd smart-calculator/frontend
npm start
```

### Step 6: Access the App

Open browser: `http://localhost:3000`

## 📋 Detailed Setup Instructions

### System Requirements

- **Node.js**: v14.0.0 or higher
- **npm**: v6.0.0 or higher
- **MongoDB**: v4.4 or higher
- **RAM**: 4GB minimum
- **Disk Space**: 500MB free space

### Verify Installation

```bash
# Check Node.js version
node --version

# Check npm version
npm --version

# Check MongoDB
mongod --version
```

### Backend Setup

1. **Navigate to backend directory**
```bash
cd smart-calculator/backend
```

2. **Install dependencies**
```bash
npm install
```

3. **Verify package.json**
Ensure all dependencies are listed:
- express
- cors
- dotenv
- mongoose
- bcryptjs
- jsonwebtoken
- axios
- multer
- sharp
- tesseract.js
- mathjs
- pdfkit

4. **Create temp directory**
```bash
mkdir temp
```

5. **Start development server**
```bash
npm run dev
```

Expected output:
```
🚀 Server running on port 5000
✅ MongoDB Connected: localhost
```

### Frontend Setup

1. **Navigate to frontend directory**
```bash
cd smart-calculator/frontend
```

2. **Install dependencies**
```bash
npm install
```

3. **Verify package.json**
Ensure all dependencies are listed:
- react
- react-dom
- react-router-dom
- axios
- recharts
- react-speech-recognition
- react-icons
- react-toastify
- mathjs

4. **Start development server**
```bash
npm start
```

Expected output:
```
Compiled successfully!
You can now view smart-calculator-frontend in the browser.
Local: http://localhost:3000
```

## 🔧 Troubleshooting

### MongoDB Connection Issues

**Problem**: Cannot connect to MongoDB
```
Error: connect ECONNREFUSED 127.0.0.1:27017
```

**Solution**:
1. Ensure MongoDB is running: `mongod`
2. Check MongoDB status: `mongo --eval "db.adminCommand('ping')"`
3. Verify connection string in .env

### OpenAI API Issues

**Problem**: AI features not working
```
Error: Failed to get AI solution
```

**Solution**:
1. Verify API key is correct
2. Check OpenAI account has credits
3. Ensure API key has proper permissions
4. Test API key: https://platform.openai.com/playground

### Port Already in Use

**Problem**: Port 5000 or 3000 already in use

**Solution**:
```bash
# Windows
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:5000 | xargs kill -9
```

Or change port in .env:
```env
PORT=5001
```

### Voice Input Not Working

**Problem**: Voice recognition not supported

**Solution**:
1. Use Chrome or Edge browser (best support)
2. Allow microphone permissions
3. Use HTTPS in production
4. Check browser console for errors

### Image Upload Issues

**Problem**: Image to math solver fails

**Solution**:
1. Ensure image is clear and well-lit
2. Use supported formats: JPG, PNG
3. Keep file size under 5MB
4. Check backend logs for OCR errors

## 🧪 Testing the Features

### 1. Test Basic Calculator
- Navigate to Home page
- Click buttons: 2 + 3 =
- Expected result: 5

### 2. Test Scientific Calculator
- Go to Scientific page
- Try: sin(0) = 0
- Try: sqrt(16) = 4

### 3. Test AI Tutor
- Go to AI Chat
- Switch to Tutor Mode
- Enter: "solve x^2 + 5x + 6 = 0"
- Should get step-by-step solution

### 4. Test Voice Input
- Go to Scientific page
- Click microphone button
- Say: "two plus three"
- Should display: 2+3

### 5. Test Image Solver
- Go to AI Chat
- Click image upload button
- Upload image with math equation
- Should extract and solve

### 6. Test Graph Mode
- Go to Graph page
- Enter: x^2
- Click Add
- Should display parabola

### 7. Test Exam Mode
- Go to Exam page
- Select 15 minutes
- Click Start Exam
- Should enter fullscreen with timer

## 🔐 Security Setup

### Production Environment

1. **Change JWT Secret**
```env
JWT_SECRET=use_a_very_long_random_string_here_at_least_32_characters
```

Generate secure secret:
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

2. **Use Environment Variables**
Never commit .env file to git

3. **Enable CORS Properly**
In `backend/server.js`, configure CORS:
```javascript
app.use(cors({
  origin: 'https://yourdomain.com',
  credentials: true
}));
```

4. **Use HTTPS**
- Get SSL certificate (Let's Encrypt)
- Configure reverse proxy (Nginx)

5. **Rate Limiting**
Add to backend:
```bash
npm install express-rate-limit
```

## 📦 Deployment

### Deploy Backend (Heroku)

```bash
# Install Heroku CLI
# Login to Heroku
heroku login

# Create app
heroku create smart-calculator-api

# Set environment variables
heroku config:set MONGODB_URI=your_mongodb_atlas_uri
heroku config:set JWT_SECRET=your_secret
heroku config:set OPENAI_API_KEY=your_key

# Deploy
git push heroku main
```

### Deploy Frontend (Vercel)

```bash
# Install Vercel CLI
npm install -g vercel

# Login
vercel login

# Deploy
cd frontend
vercel --prod
```

### Deploy Frontend (Netlify)

```bash
# Build
cd frontend
npm run build

# Deploy to Netlify
# Drag and drop 'build' folder to netlify.com
```

## 🎯 Performance Optimization

### Backend Optimization

1. **Enable Compression**
```bash
npm install compression
```

2. **Add Caching**
```bash
npm install node-cache
```

3. **Database Indexing**
Add indexes to MongoDB collections

### Frontend Optimization

1. **Code Splitting**
Already implemented with React.lazy

2. **Image Optimization**
Compress images before upload

3. **Bundle Analysis**
```bash
npm install --save-dev webpack-bundle-analyzer
```

## 📊 Monitoring

### Backend Monitoring

```bash
# Install PM2
npm install -g pm2

# Start with PM2
pm2 start server.js --name smart-calculator

# Monitor
pm2 monit
```

### Error Tracking

Consider adding:
- Sentry for error tracking
- LogRocket for session replay
- Google Analytics for usage stats

## 🆘 Getting Help

### Common Commands

```bash
# Clear npm cache
npm cache clean --force

# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install

# Check for outdated packages
npm outdated

# Update packages
npm update

# Check for security vulnerabilities
npm audit
npm audit fix
```

### Support Resources

- GitHub Issues: [repository-url]/issues
- Documentation: README.md
- Email: support@smartcalculator.com

## ✅ Checklist

Before going live:

- [ ] All dependencies installed
- [ ] MongoDB connected
- [ ] OpenAI API key configured
- [ ] JWT secret changed
- [ ] Environment variables set
- [ ] All features tested
- [ ] CORS configured
- [ ] HTTPS enabled
- [ ] Error handling implemented
- [ ] Logging configured
- [ ] Backup strategy in place
- [ ] Monitoring setup
- [ ] Documentation updated

## 🎉 Success!

If you see the Smart AI Calculator interface and can:
- ✅ Register/Login
- ✅ Perform calculations
- ✅ Use AI features
- ✅ View history
- ✅ Switch themes

**Congratulations! Your Smart AI Calculator is ready! 🚀**

---

Need help? Check the troubleshooting section or open an issue on GitHub.
