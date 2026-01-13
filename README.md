# Muhammad Hamza Portfolio

A modern, fully editable React portfolio showcasing project management and digital marketing expertise.

## 🚀 Features

- **Modern Design**: Sophisticated dark theme with smooth animations
- **Fully Responsive**: Works beautifully on all devices
- **Easy to Edit**: All content centralized in `src/data/portfolioData.js`
- **Component-Based**: Modular React components for easy maintenance
- **Performance**: Optimized with Framer Motion for smooth animations

## 📁 Project Structure

```
hamza-portfolio/
├── public/
│   └── index.html
├── src/
│   ├── components/
│   │   ├── Navigation.js
│   │   ├── Hero.js
│   │   ├── Platforms.js
│   │   ├── Services.js
│   │   ├── Projects.js
│   │   ├── Certifications.js
│   │   └── Footer.js
│   ├── data/
│   │   └── portfolioData.js  ← **EDIT THIS FILE TO UPDATE CONTENT**
│   ├── App.js
│   ├── App.css
│   └── index.js
└── package.json
```

## 🎨 How to Add New Portfolio Items

### Adding a New Project

Open `src/data/portfolioData.js` and add a new object to the `projects` array:

```javascript
{
  id: 8, // Next available ID
  title: "Your Project Title",
  category: "Category Name",
  description: "Detailed description of your project...",
  tags: ["Tag1", "Tag2", "Tag3"],
  color: "from-blue-400 to-purple-500", // Choose from existing gradients
  metrics: [
    { label: "Metric Name", value: "Value" },
    { label: "Another Metric", value: "Value" }
  ]
}
```

### Adding a New Service

Add to the `services` array in `portfolioData.js`:

```javascript
{
  icon: "🎯", // Use any emoji
  title: "Service Name",
  description: "Service description..."
}
```

### Adding a New Platform

Add to the `platforms` array:

```javascript
{
  name: "Platform Name",
  icon: "🛍️",
  description: "Platform expertise description..."
}
```

### Adding a New Certification

Add to the `certifications` array:

```javascript
{
  name: "Certification Name",
  issuer: "Issuing Organization",
  date: "Issued in 2024",
  icon: "🎓",
  color: "from-blue-500 to-blue-600"
}
```

## 🎨 Available Gradient Colors

Use these for projects and certifications:
- `from-emerald-400 to-teal-500`
- `from-cyan-400 to-blue-500`
- `from-indigo-400 to-purple-500`
- `from-orange-400 to-red-500`
- `from-pink-400 to-rose-500`
- `from-violet-400 to-purple-600`
- `from-sky-400 to-cyan-500`
- `from-blue-500 to-blue-600`
- `from-green-500 to-emerald-600`
- `from-orange-500 to-red-600`
- `from-yellow-500 to-orange-600`
- `from-green-600 to-teal-600`
- `from-purple-500 to-pink-600`

## 🛠️ Installation & Setup

1. **Install Dependencies**
```bash
npm install
```

2. **Run Development Server**
```bash
npm start
```

Your portfolio will open at `http://localhost:3000`

3. **Build for Production**
```bash
npm run build
```

## 🎯 Customization

### Change Colors
Edit CSS variables in `src/App.css`:

```css
:root {
  --accent-purple: #8b5cf6;
  --accent-blue: #3b82f6;
  --accent-pink: #ec4899;
  /* Add more colors... */
}
```

### Update Personal Info
Edit the `personalInfo` object in `src/data/portfolioData.js`:

```javascript
export const personalInfo = {
  name: "Your Name",
  title: "Your Title",
  description: "Your description...",
  stats: [
    { number: "100+", label: "Custom Stat" },
    // ...
  ]
};
```

### Modify Layout
All components are in `src/components/`. Edit any component to change its layout or styling.

## 🚀 Deployment

### Deploy to Vercel (Recommended)
1. Push your code to GitHub
2. Import project in Vercel
3. Deploy!

### Deploy to Netlify
1. Build your project: `npm run build`
2. Drag & drop the `build` folder to Netlify

### Deploy to GitHub Pages
```bash
npm install gh-pages --save-dev
```

Add to `package.json`:
```json
"homepage": "https://yourusername.github.io/portfolio",
"scripts": {
  "predeploy": "npm run build",
  "deploy": "gh-pages -d build"
}
```

Deploy: `npm run deploy`

## 📝 Tips for Best Results

1. **Keep descriptions concise** - 2-3 sentences work best
2. **Use high-contrast colors** for project gradients
3. **Update stats regularly** to keep portfolio current
4. **Add new projects** as you complete them
5. **Test on mobile** after making changes

## 🤝 Support

For questions or issues, check the code comments or modify components as needed. All components are well-documented and easy to understand.

## 📄 License

This project is open source and available for personal use.

---

Built with ❤️ using React and Framer Motion
