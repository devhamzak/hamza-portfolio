@echo off
echo ==================================
echo 📦 Hamza Portfolio Installation
echo ==================================
echo.

REM Check if Node.js is installed
echo 🔍 Checking Node.js installation...
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Node.js is not installed!
    echo.
    echo Please install Node.js first:
    echo 👉 Visit: https://nodejs.org/
    echo 👉 Download the LTS (Long Term Support^) version
    echo 👉 Run the installer
    echo 👉 Restart your command prompt
    echo.
    pause
    exit /b 1
)

for /f "tokens=*" %%i in ('node -v') do set NODE_VERSION=%%i
echo ✅ Node.js is installed: %NODE_VERSION%
echo.

REM Check if npm is installed
echo 🔍 Checking npm installation...
where npm >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ npm is not installed!
    pause
    exit /b 1
)

for /f "tokens=*" %%i in ('npm -v') do set NPM_VERSION=%%i
echo ✅ npm is installed: v%NPM_VERSION%
echo.

REM Navigate to script directory
echo 📁 Navigating to portfolio directory...
cd /d "%~dp0"
echo ✅ In directory: %CD%
echo.

REM Install dependencies
echo 📦 Installing dependencies...
echo ⏳ This may take a few minutes...
echo.

call npm install

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ==================================
    echo ✅ Installation Complete!
    echo ==================================
    echo.
    echo 🚀 To start your portfolio:
    echo    npm start
    echo.
    echo 📝 To edit content:
    echo    Open: src\data\portfolioData.js
    echo.
    echo 🏗️  To build for production:
    echo    npm run build
    echo.
    echo ==================================
) else (
    echo.
    echo ❌ Installation failed!
    echo Please check the error messages above.
)

echo.
pause
