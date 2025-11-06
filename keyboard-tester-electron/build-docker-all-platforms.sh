#!/bin/bash

# Build for both Windows and Linux using Docker
# No local Node.js or Wine installation required!

set -e  # Exit on error

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "===================================================="
echo "Building Keyboard Tester for Windows & Linux"
echo "===================================================="
echo ""

if ! docker info > /dev/null 2>&1; then
    echo "Error: Docker is not running."
    exit 1
fi

# Copy latest HTML from main directory
echo "Copying latest HTML from main directory..."
cp "$PROJECT_ROOT/keyboard-tester.html" "$SCRIPT_DIR/index.html"
echo "✓ HTML copied"
echo ""

# Clean previous builds
rm -rf dist/
mkdir -p dist/

echo "Step 1/2: Building Windows .exe..."
echo "-----------------------------------"
docker run --rm \
    -v "$SCRIPT_DIR:/project" \
    -w /project \
    electronuserland/builder:wine \
    /bin/bash -c "npm install && npm run package:win"

echo ""
echo "Step 2/2: Building Linux AppImage..."
echo "-------------------------------------"
docker run --rm \
    -v "$SCRIPT_DIR:/project" \
    -w /project \
    node:18 \
    /bin/bash -c "npm install && npm run package:linux"

echo ""
echo "===================================================="
echo "✅ Build complete for all platforms!"
echo "===================================================="
echo ""

# Copy to releases directories
echo "Copying to releases directories..."
mkdir -p "$PROJECT_ROOT/releases/electron/windows"
mkdir -p "$PROJECT_ROOT/releases/electron/linux"

if ls dist/*.exe 1> /dev/null 2>&1; then
    cp dist/*.exe "$PROJECT_ROOT/releases/electron/windows/"
fi

if ls dist/*.AppImage 1> /dev/null 2>&1; then
    cp dist/*.AppImage "$PROJECT_ROOT/releases/electron/linux/"
fi

echo ""
echo "Built files copied to releases/electron/:"
ls -lh "$PROJECT_ROOT/releases/electron/windows"/*.exe 2>/dev/null | awk '{print "  [Windows] " $9 " (" $5 ")"}'
ls -lh "$PROJECT_ROOT/releases/electron/linux"/*.AppImage 2>/dev/null | awk '{print "  [Linux]   " $9 " (" $5 ")"}'
echo ""
