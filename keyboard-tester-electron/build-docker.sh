#!/bin/bash

# Docker-based build script for Electron app
# This builds the app in a container without installing Node.js locally

echo "================================"
echo "Keyboard Tester - Docker Build"
echo "================================"
echo ""

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "Error: Docker is not running. Please start Docker and try again."
    exit 1
fi

echo "Building Docker image..."
docker build -t keyboard-tester-electron-builder .

echo ""
echo "Running build in Docker container..."
docker run --rm \
    -v "$(pwd)/dist:/app/dist" \
    keyboard-tester-electron-builder

echo ""
echo "================================"
echo "✅ Build complete!"
echo "================================"
echo ""
echo "Output files in ./dist/:"
ls -lh dist/ 2>/dev/null | grep -E '\.(exe|dmg|AppImage)$' || echo "No executables found (build may have failed)"
echo ""
