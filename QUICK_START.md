# ⚡ Quick Start Guide

Get your Smart Calculator running in **5 minutes**!

## 🚀 Fastest Way to Start

### Option 1: Use Automated Scripts (Windows)

1. **Install Dependencies**
   ```cmd
   install.bat
   ```
   This will automatically install all backend and frontend dependencies.

2. **Configure Environment**
   - Edit `backend\.env` file
   - Update `JWT_SECRET` with a random string (minimum 32 characters)
   - Add OpenAI key (optional, for AI features)

3. **Start Application**
   ```cmd
   start.bat
   ```
   This will start both backend and frontend servers automatically!

4. **Access**
   - Frontend: http://localhost:3000
   - Backend: http://localhost:5000

---

## 📋 Manual Setup (All Platforms)

### Prerequisites
- ✅ Node.js (v14+) installed
- ✅ MongoDB running
- ✅ 5 minutes of your time

### Step 1: Install Backend
```bash
cd backend
npm install
```

### Step 2: Install Frontend
```bash
cd frontend
npm install
```

### Step 3: Configure Backend
```bash
cd backend
copy .env.example .env
# Edit .env and set JWT_SECRET
```

### Step 4: Start Backend
```bash
cd backend
npm start
```

### Step 5: Start Frontend (New Terminal)
```bash
cd frontend
npm start
```

### Step 6: Use Calculator
Open http://localhost:3000 in your browser!

---

## ✅ Verification

### Test Backend
Open: http://localhost:5000/health

Should see:
```json
{
  "success": true,
  "message": "Smart Calculator API is running"
}
```

### Test Frontend
- You should see calculator interface
- Click buttons - they should work
- Try calculating: `2 + 2` = `4`

---

## 🔧 Common Issues

### Port Already in Use
Change port in `backend/.env`:
```
PORT=5001
```

### MongoDB Not Running
Start MongoDB:
- Windows: Check Services for "MongoDB Server"
- Mac: `brew services start mongodb-community`
- Linux: `sudo systemctl start mongod`

### Can't Connect to Backend
- Ensure backend is running (check terminal)
- Verify URL: http://localhost:5000/health
- Clear browser cache

---

## 🎯 What's Next?

1. **Create Account** - Register to save history
2. **Try AI Features** - Add OpenAI key for AI tutor
3. **Explore Modes** - Scientific, Graph, Programmer
4. **Change Theme** - Try different color themes
5. **Read Docs** - See README.md for all features

---

## 📞 Need Help?

- 📖 Read: [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed instructions
- 📚 See: [README.md](README.md) for full documentation
- 🔍 Check: [IMPROVEMENTS.md](IMPROVEMENTS.md) for what's been fixed

---

**That's it! You're ready to calculate! 🎉**
