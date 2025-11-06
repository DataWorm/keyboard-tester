#!/bin/bash

# Docker-based build script for Tauri app
# This builds the app in a container without installing Rust locally

echo "================================"
echo "Keyboard Tester - Tauri Docker Build"
echo "================================"
echo ""

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "Error: Docker is not running. Please start Docker and try again."
    exit 1
fi

echo "Building Docker image (this may take a while on first run)..."
docker build -t keyboard-tester-tauri-builder .

echo ""
echo "Running build in Docker container..."
echo "Note: First build will be slow as Rust compiles dependencies"
docker run --rm \
    -v "$(pwd)/src-tauri/target:/app/src-tauri/target" \
    keyboard-tester-tauri-builder

echo ""
echo "================================"
echo "✅ Build complete!"
echo "================================"
echo ""
echo "Output files:"
find src-tauri/target/release/bundle -type f \( -name "*.app" -o -name "*.dmg" -o -name "*.AppImage" -o -name "*.deb" \) 2>/dev/null | while read f; do
    echo "  - $f ($(du -sh "$f" | cut -f1))"
done
echo ""
