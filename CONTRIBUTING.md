# Contributing to Smart Calculator

Thank you for your interest in contributing to Smart Calculator! This document provides guidelines and instructions for contributing to the project.

## 📋 Table of Contents

1. [Code of Conduct](#code-of-conduct)
2. [Getting Started](#getting-started)
3. [Development Workflow](#development-workflow)
4. [Coding Standards](#coding-standards)
5. [Commit Guidelines](#commit-guidelines)
6. [Pull Request Process](#pull-request-process)
7. [Testing](#testing)
8. [Documentation](#documentation)

## 🤝 Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Focus on what is best for the community
- Show empathy towards other contributors

## 🚀 Getting Started

### Prerequisites

- Node.js (v14+)
- MongoDB (v4.4+)
- Git
- Code editor (VS Code recommended)

### Initial Setup

1. **Fork the repository**
   - Click "Fork" button on GitHub

2. **Clone your fork**
   \`\`\`bash
   git clone https://github.com/YOUR_USERNAME/smart-calculator.git
   cd smart-calculator
   \`\`\`

3. **Add upstream remote**
   \`\`\`bash
   git remote add upstream https://github.com/ORIGINAL_OWNER/smart-calculator.git
   \`\`\`

4. **Install dependencies**
   \`\`\`bash
   # Backend
   cd backend
   npm install

   # Frontend
   cd ../frontend
   npm install
   \`\`\`

5. **Configure environment**
   - Copy `backend/.env.example` to `backend/.env`
   - Update with your local settings

## 🔄 Development Workflow

### Creating a New Feature

1. **Sync with upstream**
   \`\`\`bash
   git checkout main
   git pull upstream main
   \`\`\`

2. **Create a feature branch**
   \`\`\`bash
   git checkout -b feature/your-feature-name
   \`\`\`

3. **Make your changes**
   - Write clean, documented code
   - Follow existing code style
   - Add tests if applicable

4. **Commit your changes**
   \`\`\`bash
   git add .
   git commit -m "feat: add amazing feature"
   \`\`\`

5. **Push to your fork**
   \`\`\`bash
   git push origin feature/your-feature-name
   \`\`\`

6. **Create Pull Request**
   - Go to GitHub and create a PR
   - Fill in the PR template

## 📝 Coding Standards

### JavaScript/React Style

- Use ES6+ features
- Use functional components with hooks
- Use meaningful variable names
- Add PropTypes for all components
- Keep components small and focused
- Use consistent formatting (Prettier recommended)

### Example Component

\`\`\`javascript
import React from 'react';
import PropTypes from 'prop-types';

/**
 * Button component for calculator
 * @param {string} label - Button text
 * @param {function} onClick - Click handler
 * @param {string} type - Button type
 */
const Button = ({ label, onClick, type = 'number' }) => {
  return (
    <button 
      className={\`calc-button \${type}\`}
      onClick={() => onClick(label)}
    >
      {label}
    </button>
  );
};

Button.propTypes = {
  label: PropTypes.string.isRequired,
  onClick: PropTypes.func.isRequired,
  type: PropTypes.oneOf(['number', 'operator', 'function'])
};

export default Button;
\`\`\`

### Backend API Style

- Use async/await for asynchronous operations
- Always validate input
- Use try-catch for error handling
- Return consistent response format
- Add JSDoc comments

### Example API Endpoint

\`\`\`javascript
/**
 * @desc    Calculate mathematical expression
 * @route   POST /api/calc/calculate
 * @access  Public
 */
const calculate = async (req, res) => {
  try {
    const { expression } = req.body;

    // Validate input
    if (!expression) {
      return res.status(400).json({
        success: false,
        message: 'Expression is required'
      });
    }

    // Process calculation
    const result = math.evaluate(expression);

    // Return response
    res.json({
      success: true,
      data: { expression, result }
    });
  } catch (error) {
    console.error('Calculate Error:', error);
    res.status(500).json({
      success: false,
      message: error.message
    });
  }
};
\`\`\`

### File Organization

\`\`\`
backend/
├── config/         # Configuration files
├── controllers/    # Route controllers
├── middleware/     # Custom middleware
├── models/         # Database models
├── routes/         # API routes
├── services/       # Business logic
└── utils/          # Helper functions

frontend/
├── components/     # Reusable components
├── pages/          # Page components
├── services/       # API services
├── hooks/          # Custom hooks
├── context/        # Context providers
├── utils/          # Utility functions
└── styles/         # CSS files
\`\`\`

## 📨 Commit Guidelines

### Commit Message Format

\`\`\`
<type>(<scope>): <subject>

<body>

<footer>
\`\`\`

### Types

- **feat**: New feature
- **fix**: Bug fix
- **docs**: Documentation changes
- **style**: Code style changes (formatting, etc.)
- **refactor**: Code refactoring
- **test**: Adding or updating tests
- **chore**: Maintenance tasks

### Examples

\`\`\`bash
feat(calculator): add square root function

Add square root button to scientific calculator
Implement sqrt calculation in calcService

Closes #123
\`\`\`

\`\`\`bash
fix(auth): resolve token expiration issue

- Fixed JWT token not refreshing properly
- Updated token expiry to 7 days
- Added auto-logout on token expiry

Fixes #456
\`\`\`

## 🔍 Pull Request Process

### Before Submitting

- [ ] Code follows project style guidelines
- [ ] All tests pass
- [ ] Added tests for new features
- [ ] Updated documentation
- [ ] No console.log statements (use proper logging)
- [ ] No commented-out code
- [ ] Branch is up to date with main

### PR Title Format

\`\`\`
<type>: <description>
\`\`\`

Example: `feat: add dark mode theme selector`

### PR Description Template

\`\`\`markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Changes Made
- Change 1
- Change 2
- Change 3

## Testing
How to test these changes

## Screenshots (if applicable)

## Related Issues
Closes #123
\`\`\`

### Review Process

1. At least one maintainer review required
2. All CI checks must pass
3. No merge conflicts
4. Approved PR will be merged by maintainers

## 🧪 Testing

### Running Tests

\`\`\`bash
# Backend tests
cd backend
npm test

# Frontend tests
cd frontend
npm test
\`\`\`

### Writing Tests

- Write unit tests for utility functions
- Write integration tests for API endpoints
- Write component tests for React components

### Test Example

\`\`\`javascript
describe('Button Component', () => {
  it('should render with correct label', () => {
    const { getByText } = render(
      <Button label="7" onClick={jest.fn()} />
    );
    expect(getByText('7')).toBeInTheDocument();
  });

  it('should call onClick when clicked', () => {
    const handleClick = jest.fn();
    const { getByText } = render(
      <Button label="7" onClick={handleClick} />
    );
    fireEvent.click(getByText('7'));
    expect(handleClick).toHaveBeenCalledWith('7');
  });
});
\`\`\`

## 📖 Documentation

### Code Documentation

- Add JSDoc comments for functions
- Document complex logic
- Keep comments up to date

### API Documentation

- Update `docs/API.md` for API changes
- Include request/response examples
- Document all parameters

### README Updates

- Update README.md for user-facing changes
- Add new features to features list
- Update setup instructions if needed

## 🐛 Bug Reports

### Before Reporting

- Search existing issues
- Check if it's already fixed in main branch
- Verify it's reproducible

### Bug Report Template

\`\`\`markdown
**Describe the bug**
Clear description of the bug

**To Reproduce**
1. Go to '...'
2. Click on '....'
3. See error

**Expected behavior**
What you expected to happen

**Screenshots**
If applicable

**Environment:**
- OS: [e.g. Windows 10]
- Browser: [e.g. Chrome 90]
- Node version: [e.g. 14.17.0]

**Additional context**
Any other information
\`\`\`

## 💡 Feature Requests

### Feature Request Template

\`\`\`markdown
**Is your feature request related to a problem?**
Clear description of the problem

**Describe the solution you'd like**
What you want to happen

**Describe alternatives considered**
Other solutions you've considered

**Additional context**
Any other context or screenshots
\`\`\`

## 🎯 Priority Labels

- **P0**: Critical - Breaks main functionality
- **P1**: High - Important feature/fix
- **P2**: Medium - Nice to have
- **P3**: Low - Minor improvement

## 📞 Questions?

- Open a discussion on GitHub
- Contact maintainers
- Check existing documentation

## 🙏 Thank You!

Your contributions make this project better for everyone. Thank you for taking the time to contribute!

---

**Happy Coding! 🚀**
