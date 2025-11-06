@echo off
REM Build script for creating portable executables for all platforms
REM This script builds the Keyboard Tester app for Windows, macOS, and Linux

echo ================================
echo Keyboard Tester - Build Script
echo ================================
echo.

REM Check if node_modules exists
if not exist "node_modules\" (
    echo Installing dependencies...
    call npm install
    echo.
)

REM Clean previous builds
echo Cleaning previous builds...
if exist "dist\" rmdir /s /q dist
echo.

REM Build for all platforms
echo Building for all platforms...
echo.

echo Building Windows (Portable .exe)...
call npm run package:win
echo.

echo Building macOS (.dmg)...
call npm run package:mac
echo.

echo Building Linux (AppImage)...
call npm run package:linux
echo.

echo ================================
echo Build complete!
echo ================================
echo.
echo Output files in .\dist\
dir /b dist\*.exe dist\*.dmg dist\*.AppImage 2>nul
echo.

pause
