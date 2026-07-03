#!/bin/bash
# Quick start script for running Androrat Server in Docker

set -e

DOCKER_IMAGE="androrat:latest"
CONTAINER_NAME="androrat-server"

echo "========================================"
echo "🚀 Androrat Server - Docker Runner"
echo "========================================"
echo ""

# Check if Docker image exists
if ! docker images | grep -q "$DOCKER_IMAGE"; then
    echo "📦 Building Docker image..."
    docker build -t "$DOCKER_IMAGE" .
    echo "✅ Docker image built successfully!"
    echo ""
fi

# Display instructions based on platform
echo "Running Androrat Server in Docker..."
echo ""

case "$OSTYPE" in
    linux*)
        echo "🐧 Linux detected - Using X11 forwarding"
        docker run -it --rm \
            -p 9999:9999 \
            -v /tmp/.X11-unix:/tmp/.X11-unix \
            -e DISPLAY=$DISPLAY \
            --name "$CONTAINER_NAME" \
            "$DOCKER_IMAGE"
        ;;
    darwin*)
        echo "🍎 macOS detected"
        echo "Install XQuartz first: https://www.xquartz.org"
        echo "Then run:"
        echo "  docker run -it --rm -p 9999:9999 androrat:latest"
        ;;
    *)
        echo "⚠️  Unsupported OS. Running headless..."
        docker run -it --rm \
            -p 9999:9999 \
            --name "$CONTAINER_NAME" \
            "$DOCKER_IMAGE"
        ;;
esac
