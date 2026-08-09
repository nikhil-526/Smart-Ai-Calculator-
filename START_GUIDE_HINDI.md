# 🚀 Smart AI Calculator - शुरू करने की गाइड

## ✅ Installation Complete!

आपका Smart AI Calculator install हो गया है और चल रहा है! 🎉

---

## 🌐 कैसे Access करें

### Frontend (Calculator Interface)
```
http://localhost:3000
```
Browser में यह URL खोलें

### Backend API
```
http://localhost:5000
```
Backend API यहाँ चल रहा है

---

## ⚠️ Important Note - MongoDB

**MongoDB अभी connect नहीं है!** 

आपके पास 2 options हैं:

### Option 1: MongoDB Atlas (Cloud - Recommended) ✅

1. **Free Account बनाएं**: https://www.mongodb.com/cloud/atlas
2. **Cluster Create करें** (Free M0 Cluster)
3. **Connection String Copy करें**
4. **`.env` file update करें**:

```env
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/smart-calculator
```

5. **Backend restart करें**

### Option 2: Local MongoDB Install करें

1. **Download करें**: https://www.mongodb.com/try/download/community
2. **Install करें** (default settings)
3. **Service start होगी automatically**

---

## 🎯 अभी क्या काम करेगा

### ✅ बिना MongoDB के (Offline Mode):
- ✅ Basic Calculator
- ✅ Scientific Calculator  
- ✅ Local Calculations
- ✅ Theme Switching
- ✅ Voice Input (browser support के साथ)

### ❌ MongoDB चाहिए:
- ❌ User Registration/Login
- ❌ History Save करना
- ❌ AI Tutor (OpenAI API key भी चाहिए)
- ❌ Image to Math Solver

---

## 🔑 OpenAI API Key (AI Features के लिए)

AI Tutor और Image Solver use करने के लिए:

1. **API Key लें**: https://platform.openai.com/api-keys
2. **`.env` file में add करें**:

```env
OPENAI_API_KEY=sk-your-actual-api-key-here
```

3. **Backend restart करें**

---

## 📱 कैसे Use करें

### 1. Browser खोलें
```
http://localhost:3000
```

### 2. Features Try करें:

#### Basic Calculator
- Home page पर calculator दिखेगा
- Buttons click करें या keyboard use करें
- `+`, `-`, `*`, `/` operations करें

#### Scientific Calculator
- "Scientific" tab पर click करें
- Advanced functions: sin, cos, tan, log, ln
- Constants: π, e
- Memory functions: M+, M-, MR, MC

#### Voice Input 🎤
- Scientific calculator में microphone button click करें
- Equation बोलें: "two plus three"
- Calculator convert करेगा

#### Themes 🎨
- Navbar में theme buttons हैं
- ☀️ Light Theme
- 🌙 Dark Theme  
- ⚡ Neon Theme

#### Graph Mode 📊
- "Graph" tab पर जाएं
- Expression enter करें: `x^2`, `sin(x)`
- "Add" click करें
- Multiple graphs plot करें
- Zoom controls use करें

#### Exam Mode ⏰
- "Exam" tab पर जाएं
- Timer select करें (15-120 minutes)
- "Start Exam" click करें
- Fullscreen mode में calculator

---

## 🔧 Troubleshooting

### Frontend नहीं खुल रहा?
```bash
# Check करें कि process चल रहा है
# Browser में manually खोलें: http://localhost:3000
```

### Backend error दिख रहा है?
```bash
# MongoDB Atlas use करें (easier)
# या local MongoDB install करें
```

### Port already in use?
```bash
# .env में port change करें
PORT=5001
```

---

## 📚 Documentation

- **Quick Start**: `QUICK_START.md`
- **Full Setup**: `SETUP.md`
- **Features**: `FEATURES.md`
- **Visual Guide**: `VISUAL_GUIDE.md`

---

## 🎉 Ready to Use!

आपका calculator **चल रहा है**! 

### अभी Try करें:
1. ✅ Browser में `http://localhost:3000` खोलें
2. ✅ Basic calculations करें
3. ✅ Scientific functions try करें
4. ✅ Themes switch करें
5. ✅ Graphs plot करें

### MongoDB Setup के बाद:
1. Register account
2. Login करें
3. History save होगी
4. AI features use करें

---

## 🆘 Help चाहिए?

- **Documentation**: सभी `.md` files पढ़ें
- **Issues**: GitHub पर issue create करें
- **Quick Help**: `SETUP.md` देखें

---

**Happy Calculating! 🧮✨**

*Made with ❤️ for you!*
