#!/bin/bash

# Docker build for Linux only (fast, no Wine needed)

set -e  # Exit on error

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
RELEASES_DIR="$PROJECT_ROOT/releases/electron/linux"

echo "Building Keyboard Tester (Electron) for Linux in Docker..."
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

# Clean previous build
rm -rf dist/

# Build for Linux only
docker run --rm \
    -v "$SCRIPT_DIR:/app" \
    -w /app \
    node:18 \
    /bin/bash -c "npm install && npm run package:linux"

echo ""
echo "Build complete!"

# Copy to releases directory
if ls dist/*.AppImage 1> /dev/null 2>&1; then
    echo "Copying executables to releases directory..."
    mkdir -p "$RELEASES_DIR"
    cp dist/*.AppImage "$RELEASES_DIR/"
    echo ""
    echo "✓ Linux AppImage created and copied to releases/linux/:"
    ls -lh "$RELEASES_DIR"/*.AppImage | awk '{print "  " $9 " (" $5 ")"}'
else
    echo "❌ No AppImage found. Build may have failed."
    exit 1
fi

echo ""
echo "Release ready at: $RELEASES_DIR"
