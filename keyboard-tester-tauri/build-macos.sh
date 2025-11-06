#!/bin/bash

# Local build for macOS (Tauri)
# Note: macOS builds can ONLY be done on macOS (no Docker support)
# Requires: Rust and Node.js installed locally

set -e  # Exit on error

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
RELEASES_DIR="$PROJECT_ROOT/releases/tauri/macos"

echo "===================================="
echo "Building macOS .app (Tauri)"
echo "===================================="
echo ""

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "❌ Error: macOS builds can only be created on macOS"
    echo "   Current OS: $OSTYPE"
    echo ""
    echo "   macOS builds cannot be cross-compiled in Docker due to:"
    echo "   - Apple license restrictions"
    echo "   - Code signing requirements"
    echo "   - System WebView dependencies"
    echo ""
    echo "   To build for macOS:"
    echo "   1. Run this script on a Mac"
    echo "   2. Ensure Rust is installed: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh"
    echo "   3. Ensure Node.js is installed: brew install node"
    echo ""
    exit 1
fi

# Check if Rust is installed
if ! command -v cargo &> /dev/null; then
    echo "❌ Error: Rust is not installed"
    echo "   Install with: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh"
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
mkdir -p "$SCRIPT_DIR/public"
cp "$PROJECT_ROOT/keyboard-tester.html" "$SCRIPT_DIR/public/index.html"
echo "✓ HTML copied to public/index.html"
echo ""

# Install npm dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "Installing npm dependencies..."
    npm install
    echo ""
fi

# Clean previous build
echo "Cleaning previous builds..."
rm -rf src-tauri/target/release/bundle/macos
echo ""

# Build for macOS
echo "Building Tauri app for macOS..."
echo "(This may take a few minutes on first build)"
npm run build

echo ""
echo "===================================="
echo "✅ Build complete!"
echo "===================================="
echo ""

# Copy to releases directory
if [ -d "src-tauri/target/release/bundle/macos" ]; then
    echo "Copying .app to releases directory..."
    mkdir -p "$RELEASES_DIR"

    # Find and copy .app bundles
    find src-tauri/target/release/bundle/macos -name "*.app" -exec cp -r {} "$RELEASES_DIR/" \;

    # Find and copy .dmg if it exists
    find src-tauri/target/release/bundle/dmg -name "*.dmg" -exec cp {} "$RELEASES_DIR/" \; 2>/dev/null || true

    echo ""
    echo "✓ macOS build copied to releases/macos/:"
    ls -lh "$RELEASES_DIR" | grep -E '(\.app|\.dmg)' | awk '{print "  " $9 " (" $5 ")"}'
    du -sh "$RELEASES_DIR"/*.app 2>/dev/null | awk '{print "  " $2 " (" $1 ")"}'
else
    echo "❌ No macOS build found. Build may have failed."
    exit 1
fi

echo ""
echo "Release ready at: $RELEASES_DIR"
