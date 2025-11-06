#!/bin/bash

# Docker build for Windows .exe using Wine
# Uses official electron-builder Docker image with Wine pre-installed

set -e  # Exit on error

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
RELEASES_DIR="$PROJECT_ROOT/releases/electron/windows"

echo "================================"
echo "Building Windows .exe in Docker"
echo "================================"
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

echo "Note: Using electronuserland/builder:wine image (includes Wine for Windows cross-compilation)"
echo ""

# Clean previous Windows builds
rm -rf dist/win-* dist/*.exe

# Build using official electron-builder image
docker run --rm \
    -v "$SCRIPT_DIR:/project" \
    -w /project \
    electronuserland/builder:wine \
    /bin/bash -c "npm install && npm run package:win"

echo ""
echo "================================"
echo "Build complete!"
echo "================================"
echo ""

# Copy to releases directory
if ls dist/*.exe 1> /dev/null 2>&1; then
    echo "Copying executables to releases directory..."
    mkdir -p "$RELEASES_DIR"
    cp dist/*.exe "$RELEASES_DIR/"
    echo ""
    echo "✓ Windows executables created and copied to releases/windows/:"
    ls -lh "$RELEASES_DIR"/*.exe | awk '{print "  " $9 " (" $5 ")"}'
else
    echo "❌ No .exe files found. Build may have failed."
    echo "Check dist/ directory:"
    ls -la dist/ 2>/dev/null || echo "dist/ directory not found"
    exit 1
fi

echo ""
echo "Release ready at: $RELEASES_DIR"
