#!/bin/bash

echo "=================================="
echo "📦 Hamza Portfolio Installation"
echo "=================================="
echo ""

# Check if Node.js is installed
echo "🔍 Checking Node.js installation..."
if ! command -v node &> /dev/null
then
    echo "❌ Node.js is not installed!"
    echo ""
    echo "Please install Node.js first:"
    echo "👉 Visit: https://nodejs.org/"
    echo "👉 Download the LTS (Long Term Support) version"
    echo "👉 Run the installer"
    echo "👉 Restart your terminal"
    exit 1
fi

NODE_VERSION=$(node -v)
echo "✅ Node.js is installed: $NODE_VERSION"
echo ""

# Check if npm is installed
echo "🔍 Checking npm installation..."
if ! command -v npm &> /dev/null
then
    echo "❌ npm is not installed!"
    exit 1
fi

NPM_VERSION=$(npm -v)
echo "✅ npm is installed: $NPM_VERSION"
echo ""

# Navigate to portfolio directory
echo "📁 Navigating to portfolio directory..."
cd "$(dirname "$0")"
echo "✅ In directory: $(pwd)"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
echo "⏳ This may take a few minutes..."
echo ""

npm install

if [ $? -eq 0 ]; then
    echo ""
    echo "=================================="
    echo "✅ Installation Complete!"
    echo "=================================="
    echo ""
    echo "🚀 To start your portfolio:"
    echo "   npm start"
    echo ""
    echo "📝 To edit content:"
    echo "   Open: src/data/portfolioData.js"
    echo ""
    echo "🏗️  To build for production:"
    echo "   npm run build"
    echo ""
    echo "=================================="
else
    echo ""
    echo "❌ Installation failed!"
    echo "Please check the error messages above."
    exit 1
fi
