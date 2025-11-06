#!/bin/bash

# Tauri Docker build for Linux (AppImage/deb)
# This will take 5-10 minutes on first run due to Rust compilation

set -e  # Exit on error

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
RELEASES_DIR="$PROJECT_ROOT/releases/tauri/linux"

echo "Building Keyboard Tester (Tauri) for Linux in Docker..."
echo "Note: First build will be slow (~5-10 min) as Rust compiles dependencies"
echo ""

if ! docker info > /dev/null 2>&1; then
    echo "Error: Docker is not running."
    exit 1
fi

# Copy latest HTML from main directory
echo "Copying latest HTML from main directory..."
mkdir -p "$SCRIPT_DIR/public"
cp "$PROJECT_ROOT/keyboard-tester.html" "$SCRIPT_DIR/public/index.html"
echo "✓ HTML copied to public/index.html"
echo ""

# Create target directory to persist Rust build cache
mkdir -p src-tauri/target

# Build using official Rust image
docker run --rm \
    -v "$SCRIPT_DIR:/app" \
    -v "$SCRIPT_DIR/src-tauri/target:/app/src-tauri/target" \
    -w /app \
    rust:1.91 \
    /bin/bash -c '
        echo "Installing Node.js..."
        curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
        apt-get install -y nodejs && \

        echo "Installing Tauri dependencies..." && \
        apt-get update && apt-get install -y \
            libwebkit2gtk-4.1-dev \
            build-essential \
            curl \
            wget \
            file \
            libssl-dev \
            libgtk-3-dev \
            libayatana-appindicator3-dev \
            librsvg2-dev \
            patchelf && \

        echo "Installing npm dependencies..." && \
        npm install && \

        echo "Building Tauri app..." && \
        npm run build
    '

echo ""
echo "Build complete!"

# Copy to releases directory
BUILT_FILES=$(find src-tauri/target/release/bundle -type f \( -name "*.AppImage" -o -name "*.deb" \) 2>/dev/null || true)

if [ -n "$BUILT_FILES" ]; then
    echo "Copying to releases directory..."
    mkdir -p "$RELEASES_DIR"

    while IFS= read -r file; do
        cp "$file" "$RELEASES_DIR/"
    done <<< "$BUILT_FILES"

    echo ""
    echo "✓ Tauri builds copied to releases/linux/:"
    ls -lh "$RELEASES_DIR" | grep -E '\.(AppImage|deb)$' | awk '{print "  " $9 " (" $5 ")"}'
else
    echo "❌ No AppImage or .deb found. Build may have failed."
    exit 1
fi

echo ""
echo "Release ready at: $RELEASES_DIR"
