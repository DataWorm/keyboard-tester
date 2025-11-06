#!/bin/bash

# Local build for Windows (Tauri)
# Note: Windows builds can ONLY be done on Windows (no cross-compilation support)
# Requires: Rust and Node.js installed locally on Windows

set -e  # Exit on error

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
RELEASES_DIR="$PROJECT_ROOT/releases/tauri/windows"

echo "===================================="
echo "Building Windows .exe (Tauri)"
echo "===================================="
echo ""

# Check if running on Windows
if [[ "$OSTYPE" != "msys" && "$OSTYPE" != "win32" && "$OSTYPE" != "cygwin" ]]; then
    echo "❌ Error: Windows builds can only be created on Windows"
    echo "   Current OS: $OSTYPE"
    echo ""
    echo "   Windows builds cannot be cross-compiled due to:"
    echo "   - WebView2 dependency (Windows-specific)"
    echo "   - MSVC toolchain requirements"
    echo "   - Windows API dependencies"
    echo ""
    echo "   To build for Windows:"
    echo "   1. Run this script on a Windows machine"
    echo "   2. Ensure Rust is installed: https://rustup.rs/"
    echo "   3. Ensure Node.js is installed: https://nodejs.org/"
    echo ""
    echo "   Alternative: Use Electron for cross-platform Windows builds"
    echo "   cd ../keyboard-tester-electron && ./build-docker-windows.sh"
    echo ""
    exit 1
fi

# Check if Rust is installed
if ! command -v cargo &> /dev/null; then
    echo "❌ Error: Rust is not installed"
    echo "   Install from: https://rustup.rs/"
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Error: Node.js is not installed"
    echo "   Install from: https://nodejs.org/"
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

# Add Windows target if not already added
echo "Ensuring Windows target is installed..."
rustup target add x86_64-pc-windows-msvc 2>/dev/null || true
echo ""

# Clean previous build
echo "Cleaning previous builds..."
rm -rf src-tauri/target/release/bundle/msi src-tauri/target/release/bundle/nsis
echo ""

# Build for Windows
echo "Building Tauri app for Windows..."
echo "(This may take a few minutes on first build)"
npm run build

echo ""
echo "===================================="
echo "✅ Build complete!"
echo "===================================="
echo ""

# Copy to releases directory
if [ -d "src-tauri/target/release/bundle/msi" ] || [ -d "src-tauri/target/release/bundle/nsis" ]; then
    echo "Copying .msi/.exe to releases directory..."
    mkdir -p "$RELEASES_DIR"

    # Find and copy MSI installers
    find src-tauri/target/release/bundle/msi -name "*.msi" -exec cp {} "$RELEASES_DIR/" \; 2>/dev/null || true

    # Find and copy NSIS installers
    find src-tauri/target/release/bundle/nsis -name "*.exe" -exec cp {} "$RELEASES_DIR/" \; 2>/dev/null || true

    echo ""
    echo "✓ Windows build copied to releases/tauri/windows/:"
    ls -lh "$RELEASES_DIR" 2>/dev/null || dir "$RELEASES_DIR"
else
    echo "❌ No Windows build found. Build may have failed."
    exit 1
fi

echo ""
echo "Release ready at: $RELEASES_DIR"
