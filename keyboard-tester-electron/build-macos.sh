#!/bin/bash

# Local build for macOS
# Note: macOS builds can ONLY be done on macOS (no Docker support)
# Requires: Node.js and npm installed locally

set -e  # Exit on error

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
RELEASES_DIR="$PROJECT_ROOT/releases/electron/macos"

echo "===================================="
echo "Building macOS .dmg (Local Build)"
echo "===================================="
echo ""

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "❌ Error: macOS builds can only be created on macOS"
    echo "   Current OS: $OSTYPE"
    echo ""
    echo "   macOS builds cannot be cross-compiled in Docker due to:"
    echo "   - Apple license restrictions (no macOS Docker images)"
    echo "   - Code signing requirements"
    echo "   - Xcode dependency"
    echo ""
    echo "   To build for macOS:"
    echo "   1. Run this script on a Mac"
    echo "   2. Ensure Node.js is installed: brew install node"
    echo ""
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Error: Node.js is not installed"
    echo "   Install with: brew install node"
    exit 1
fi

# Copy latest HTML from main directory
echo "Copying latest HTML from main directory..."
cp "$PROJECT_ROOT/keyboard-tester.html" "$SCRIPT_DIR/index.html"
echo "✓ HTML copied"
echo ""

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "Installing dependencies..."
    npm install
    echo ""
fi

# Clean previous build
echo "Cleaning previous builds..."
rm -rf dist/mac* dist/*.dmg
echo ""

# Build for macOS
echo "Building macOS .dmg..."
npm run package:mac

echo ""
echo "===================================="
echo "✅ Build complete!"
echo "===================================="
echo ""

# Copy to releases directory
if ls dist/*.dmg 1> /dev/null 2>&1; then
    echo "Copying .dmg to releases directory..."
    mkdir -p "$RELEASES_DIR"
    cp dist/*.dmg "$RELEASES_DIR/"
    echo ""
    echo "✓ macOS .dmg created and copied to releases/macos/:"
    ls -lh "$RELEASES_DIR"/*.dmg | awk '{print "  " $9 " (" $5 ")"}'
else
    echo "❌ No .dmg files found. Build may have failed."
    exit 1
fi

echo ""
echo "Release ready at: $RELEASES_DIR"
