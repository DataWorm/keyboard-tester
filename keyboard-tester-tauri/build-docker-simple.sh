#!/bin/bash

# Simple Tauri Docker build
# Builds using official Rust image without custom Dockerfile

echo "Building Keyboard Tester (Tauri) in Docker..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "Error: Docker is not running."
    exit 1
fi

# Use the official Tauri GitHub Action image for building
docker run --rm \
    -v "$(pwd):/app" \
    -w /app \
    rust:1.91 \
    /bin/bash -c "
        # Install Node.js
        curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
        apt-get install -y nodejs && \

        # Install Tauri dependencies
        apt-get update && apt-get install -y \
            libwebkit2gtk-4.0-dev \
            build-essential \
            curl \
            wget \
            file \
            libssl-dev \
            libgtk-3-dev \
            libayatana-appindicator3-dev \
            librsvg2-dev && \

        # Install npm dependencies
        npm install && \

        # Build
        npm run build
    "

echo ""
echo "Build complete! Files:"
find src-tauri/target/release/bundle -type d -name "*.app" -o -type f \( -name "*.dmg" -o -name "*.AppImage" -o -name "*.deb" \) 2>/dev/null | while read f; do
    echo "  - $f ($(du -sh "$f" | cut -f1))"
done
