#!/bin/bash

# Simple Docker build - only builds for current platform
# Use this for faster builds when you don't need all platforms

echo "Building Keyboard Tester (Electron) in Docker..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "Error: Docker is not running."
    exit 1
fi

# Clean previous build
rm -rf dist/

# Build and run
docker run --rm \
    -v "$(pwd):/app" \
    -w /app \
    node:18 \
    /bin/bash -c "npm install && npm run build:all"

echo ""
echo "Build complete! Files in ./dist/"
ls -lh dist/ 2>/dev/null | grep -E '\.(exe|dmg|AppImage)$'
