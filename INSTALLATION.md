# 🚀 Complete Installation Guide

## Prerequisites

Before installing, make sure you have **Node.js** installed on your computer.

### 📥 Install Node.js

**Don't have Node.js?** Follow these steps:

#### Windows:
1. Go to https://nodejs.org/
2. Download the **LTS version** (recommended)
3. Run the installer (.msi file)
4. Click "Next" through the installation
5. Restart your computer

#### Mac:
1. Go to https://nodejs.org/
2. Download the **LTS version** (recommended)
3. Run the installer (.pkg file)
4. Follow the installation wizard
5. Restart Terminal

#### Linux (Ubuntu/Debian):
```bash
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt-get install -y nodejs
```

### ✅ Verify Installation

Open your terminal/command prompt and type:
```bash
node -v
npm -v
```

You should see version numbers like:
```
v18.17.0
9.6.7
```

---

## 📦 Install Your Portfolio

### Method 1: Automated Installation (Easiest)

#### On Windows:
1. Open the `hamza-portfolio` folder
2. **Double-click** `install.bat`
3. Wait for installation to complete
4. Type `npm start` to run your portfolio

#### On Mac/Linux:
1. Open Terminal
2. Navigate to the folder:
   ```bash
   cd path/to/hamza-portfolio
   ```
3. Make the script executable:
   ```bash
   chmod +x install.sh
   ```
4. Run the installer:
   ```bash
   ./install.sh
   ```
5. Start your portfolio:
   ```bash
   npm start
   ```

### Method 2: Manual Installation

1. **Open Terminal/Command Prompt**

2. **Navigate to the portfolio folder:**
   ```bash
   cd path/to/hamza-portfolio
   ```
   
   Example Windows:
   ```bash
   cd C:\Users\YourName\Downloads\hamza-portfolio
   ```
   
   Example Mac:
   ```bash
   cd ~/Downloads/hamza-portfolio
   ```

3. **Install dependencies:**
   ```bash
   npm install
   ```
   
   This will take 2-5 minutes. You'll see a progress bar.

4. **Start the development server:**
   ```bash
   npm start
   ```

5. **Open your browser:**
   Your portfolio will automatically open at `http://localhost:3000`

---

## 🎯 What to Do After Installation

### 1. Edit Your Content
Open this file in any text editor:
```
src/data/portfolioData.js
```

Change:
- Your name
- Your title
- Your projects
- Your services
- Your certifications

### 2. See Changes Live
Save the file - your browser will automatically refresh!

### 3. Customize Design (Optional)
Edit colors in:
```
src/App.css
```

---

## 🛠️ Common Commands

| Command | What it does |
|---------|-------------|
| `npm start` | Start development server |
| `npm run build` | Create production build |
| `npm test` | Run tests (optional) |

---

## 🆘 Troubleshooting

### Problem: "npm: command not found"
**Solution:** Node.js is not installed or not in PATH
- Reinstall Node.js from https://nodejs.org/
- Restart your terminal/computer

### Problem: "Port 3000 already in use"
**Solution:** Another app is using port 3000
```bash
# Option 1: Kill the process
npx kill-port 3000

# Option 2: Use different port
PORT=3001 npm start
```

### Problem: Installation fails with errors
**Solution:** 
```bash
# Delete node_modules and try again
rm -rf node_modules package-lock.json  # Mac/Linux
rd /s /q node_modules & del package-lock.json  # Windows

# Install again
npm install
```

### Problem: "Permission denied" (Mac/Linux)
**Solution:** 
```bash
sudo npm install
```

### Problem: Changes not showing in browser
**Solution:**
- Hard refresh: `Ctrl+Shift+R` (Windows) or `Cmd+Shift+R` (Mac)
- Clear browser cache
- Stop server (`Ctrl+C`) and restart (`npm start`)

### Problem: Blank white screen
**Solution:**
- Open browser console (F12)
- Look for error messages
- Check if all files saved properly

---

## 📱 View on Mobile

After running `npm start`:

1. Look at terminal - find the "Network" address
   ```
   Local:    http://localhost:3000
   Network:  http://192.168.1.5:3000  ← Use this one
   ```

2. Make sure your phone is on the **same WiFi network**

3. Open the Network address on your phone's browser

---

## 🚀 Deploy to Internet (Free!)

### Option 1: Vercel (Recommended)

1. Create account at https://vercel.com
2. Install Vercel CLI:
   ```bash
   npm install -g vercel
   ```
3. Deploy:
   ```bash
   vercel
   ```
4. Follow the prompts
5. Get your live URL!

### Option 2: Netlify

1. Build your site:
   ```bash
   npm run build
   ```
2. Go to https://netlify.com
3. Drag the `build` folder to Netlify
4. Get your live URL!

### Option 3: GitHub Pages

1. Install gh-pages:
   ```bash
   npm install gh-pages --save-dev
   ```

2. Add to `package.json`:
   ```json
   "homepage": "https://yourusername.github.io/portfolio",
   "scripts": {
     "predeploy": "npm run build",
     "deploy": "gh-pages -d build"
   }
   ```

3. Deploy:
   ```bash
   npm run deploy
   ```

---

## 📚 File Structure

```
hamza-portfolio/
├── public/              # Static files
│   └── index.html      
├── src/                 # Source code
│   ├── components/     # React components
│   │   ├── Hero.js
│   │   ├── Projects.js
│   │   └── ...
│   ├── data/           
│   │   └── portfolioData.js  ← EDIT THIS!
│   ├── App.js          # Main app
│   └── App.css         # Styles
├── package.json        # Dependencies
└── README.md          # Documentation
```

---

## ✅ Quick Checklist

- [ ] Node.js installed (`node -v` works)
- [ ] Dependencies installed (`npm install` complete)
- [ ] Portfolio running (`npm start` works)
- [ ] Browser shows portfolio (http://localhost:3000)
- [ ] Edited personal info in `portfolioData.js`
- [ ] Tested on mobile (optional)
- [ ] Ready to deploy! (optional)

---

## 🎓 Learning Resources

**New to React?**
- https://react.dev/learn
- https://www.youtube.com/watch?v=Tn6-PIqc4UM

**Need help with terminal/command line?**
- Windows: https://www.youtube.com/watch?v=MBBWVgE0ewk
- Mac: https://www.youtube.com/watch?v=aKRYQsKR46I

**Want to learn more?**
- React documentation: https://react.dev
- Framer Motion (animations): https://www.framer.com/motion/

---

## 💡 Pro Tips

1. **Save often** - Changes appear instantly
2. **Use VS Code** - Best editor for React (https://code.visualstudio.com/)
3. **Learn Git** - Version control your changes
4. **Backup regularly** - Copy the folder before major changes
5. **Test frequently** - Check mobile view often

---

## 📞 Need More Help?

1. Check the error message carefully
2. Google the error message
3. Check if Node.js is properly installed
4. Make sure you're in the right directory
5. Try restarting your terminal

---

**Ready? Let's get started! 🚀**

```bash
cd hamza-portfolio
npm install
npm start
```

Your portfolio will open at http://localhost:3000
