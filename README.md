# 🧮 Smart Calculator

A professional, full-stack AI-powered calculator application with advanced mathematical capabilities, image recognition (OCR), and intelligent tutoring features.

![React](https://img.shields.io/badge/React-18.2.0-blue)
![Node.js](https://img.shields.io/badge/Node.js-Express-green)
![MongoDB](https://img.shields.io/badge/Database-MongoDB-brightgreen)
![AI](https://img.shields.io/badge/AI-OpenAI-orange)

## ✨ Features

### 🎯 Core Features
- **Basic Calculator** - Standard arithmetic operations with clean UI
- **Scientific Calculator** - Advanced mathematical functions (sin, cos, tan, log, etc.)
- **Graphing Calculator** - Visualize mathematical functions with interactive graphs
- **Programmer Mode** - Binary, Hexadecimal, and Octal conversions
- **History Management** - Save and review calculation history

### 🤖 AI-Powered Features
- **AI Tutor** - Step-by-step explanations for mathematical problems
- **Chat Assistant** - Ask math questions in natural language
- **Image Recognition (OCR)** - Take photos of equations and get solutions
- **PDF Export** - Generate professional PDF reports of solutions

### 🎨 User Experience
- **Multiple Themes** - Light, dark, and custom color themes
- **Keyboard Shortcuts** - Fast navigation and input
- **Voice Input** - Hands-free calculation (Web Speech API)
- **Offline Mode** - Works without internet connection
- **Responsive Design** - Mobile, tablet, and desktop optimized

### 🎓 Learning Features
- **Formula Library** - Quick reference for common formulas
- **Math Games** - Practice arithmetic with fun challenges
- **Exam Mode** - Simplified interface for test-taking
- **Life & Finance Calculator** - EMI, compound interest, etc.

## 🏗️ Tech Stack

### Frontend
- **React 18** - UI framework
- **React Router** - Navigation
- **Recharts** - Data visualization
- **Math.js** - Mathematical computations
- **Axios** - API communication
- **React Toastify** - Notifications

### Backend
- **Node.js + Express** - Server framework
- **MongoDB + Mongoose** - Database
- **JWT** - Authentication
- **OpenAI API** - AI features
- **Tesseract.js** - OCR functionality
- **Multer + Sharp** - Image processing
- **PDFKit** - PDF generation

## 📋 Prerequisites

Before you begin, ensure you have the following installed:
- **Node.js** (v14 or higher) - [Download](https://nodejs.org/)
- **MongoDB** (v4.4 or higher) - [Download](https://www.mongodb.com/try/download/community)
- **npm** or **yarn** - Comes with Node.js

## 🚀 Quick Start

### 1. Clone the Repository
\`\`\`bash
git clone <your-repo-url>
cd smart-calculator
\`\`\`

### 2. Backend Setup

\`\`\`bash
# Navigate to backend directory
cd backend

# Install dependencies
npm install

# Configure environment variables
# Copy .env.example to .env and update values
copy .env.example .env

# Edit .env file with your configuration:
# - Generate a strong JWT_SECRET
# - Add your OpenAI API key (optional, for AI features)
# - Configure MongoDB URI

# Start the backend server
npm start
\`\`\`

The backend will run on `http://localhost:5000`

### 3. Frontend Setup

Open a **new terminal** window:

\`\`\`bash
# Navigate to frontend directory
cd frontend

# Install dependencies
npm install

# Start the development server
npm start
\`\`\`

The frontend will automatically open at `http://localhost:3000`

## 🔧 Configuration

### Backend Environment Variables

Edit `backend/.env`:

\`\`\`env
# Server Configuration
PORT=5000
NODE_ENV=development

# Database
MONGODB_URI=mongodb://localhost:27017/smart-calculator

# Authentication (IMPORTANT: Change in production!)
# Generate secure secret: node -e "console.log(require('crypto').randomBytes(64).toString('hex'))"
JWT_SECRET=your_strong_secret_key_minimum_32_characters

# OpenAI API (Optional - Required for AI features)
OPENAI_API_KEY=your_openai_api_key_here

# CORS Configuration
ALLOWED_ORIGINS=http://localhost:3000

# Rate Limiting
RATE_LIMIT_WINDOW_MS=900000
RATE_LIMIT_MAX_REQUESTS=100
\`\`\`

### Frontend Configuration

The frontend automatically connects to `http://localhost:5000`. To change this, edit:

`frontend/src/services/api.js`:
\`\`\`javascript
const API_BASE_URL = 'http://localhost:5000';
\`\`\`

## 📚 API Documentation

### Authentication Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/auth/register` | Register new user | No |
| POST | `/api/auth/login` | Login user | No |
| GET | `/api/auth/profile` | Get user profile | Yes |
| PUT | `/api/auth/preferences` | Update preferences | Yes |

### Calculator Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/calc/calculate` | Basic calculation | Optional |
| POST | `/api/calc/graph` | Graph function | Optional |
| GET | `/api/calc/history` | Get history | Yes |
| DELETE | `/api/calc/history` | Clear history | Yes |

### AI Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/ai/tutor` | Get AI solution | Optional |
| POST | `/api/ai/chat` | Chat with AI | Optional |
| POST | `/api/ai/image-solve` | OCR solve | Optional |
| POST | `/api/ai/generate-pdf` | Generate PDF | Yes |

For detailed API documentation, see [docs/API.md](./docs/API.md)

## 🧪 Testing

### Run Backend Tests
\`\`\`bash
cd backend
npm test
\`\`\`

### Run Frontend Tests
\`\`\`bash
cd frontend
npm test
\`\`\`

### Run Tests in Watch Mode
\`\`\`bash
npm test -- --watch
\`\`\`

## 📦 Building for Production

### Backend
\`\`\`bash
cd backend
# Set NODE_ENV=production in .env
npm start
\`\`\`

### Frontend
\`\`\`bash
cd frontend
npm run build
\`\`\`

The optimized build will be in `frontend/build/` directory.

## 🎨 Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `0-9` | Number input |
| `+ - * /` | Operations |
| `Enter` | Calculate |
| `Escape` | Clear |
| `Backspace` | Delete last character |
| `Ctrl + H` | Toggle history |
| `Ctrl + T` | Change theme |

## 🔒 Security Features

- ✅ JWT-based authentication
- ✅ Password hashing (bcrypt)
- ✅ Input validation and sanitization
- ✅ CORS configuration
- ✅ Security headers
- ✅ File upload validation
- ✅ Rate limiting ready
- ✅ XSS protection

## 🐛 Troubleshooting

### MongoDB Connection Error
\`\`\`bash
# Ensure MongoDB is running
# Windows: mongod --dbpath "C:\data\db"
# Mac/Linux: sudo systemctl start mongodb
\`\`\`

### Port Already in Use
\`\`\`bash
# Backend: Change PORT in backend/.env
# Frontend: Set PORT=3001 in frontend/.env
\`\`\`

### OpenAI API Errors
- Verify your API key in `backend/.env`
- Check API quota and billing
- AI features will gracefully fallback if unavailable

### Build Errors
\`\`\`bash
# Clear cache and reinstall
rm -rf node_modules package-lock.json
npm install
\`\`\`

## 📱 Progressive Web App (PWA)

The frontend can be installed as a PWA:
1. Open the app in Chrome/Edge
2. Click "Install" icon in address bar
3. Use as standalone app

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License.

## 🙏 Acknowledgments

- **OpenAI** - AI-powered features
- **Math.js** - Mathematical computation library
- **Tesseract.js** - OCR functionality
- **Recharts** - Graph visualization
- **React Community** - Amazing ecosystem

## 📞 Support

For issues, questions, or suggestions:
- Open an issue on GitHub
- Contact: your-email@example.com

---

Made with ❤️ by Your Name

**Happy Calculating! 🎉**
