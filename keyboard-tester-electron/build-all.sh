#!/bin/bash

# Build script for creating portable executables for all platforms
# This script builds the Keyboard Tester app for Windows, macOS, and Linux

echo "================================"
echo "Keyboard Tester - Build Script"
echo "================================"
echo ""

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "Installing dependencies..."
    npm install
    echo ""
fi

# Clean previous builds
echo "Cleaning previous builds..."
rm -rf dist/
echo ""

# Build for all platforms
echo "Building for all platforms..."
echo ""

echo "📦 Building Windows (Portable .exe)..."
npm run package:win
echo ""

echo "📦 Building macOS (.dmg)..."
npm run package:mac
echo ""

echo "📦 Building Linux (AppImage)..."
npm run package:linux
echo ""

echo "================================"
echo "✅ Build complete!"
echo "================================"
echo ""
echo "Output files in ./dist/:"
ls -lh dist/ | grep -E '\.(exe|dmg|AppImage)$'
echo ""
