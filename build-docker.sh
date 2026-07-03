#!/bin/bash

# Docker build and run script for Androrat
# Avoids snap library conflicts

set -e

DOCKER_IMAGE="androrat:latest"
CONTAINER_NAME="androrat-server"

echo "========================================"
echo "Building Androrat Docker Image"
echo "========================================"

# Build Docker image
docker build -t "$DOCKER_IMAGE" .

echo ""
echo "========================================"
echo "✅ Build Complete!"
echo "========================================"
echo ""
echo "To run the server:"
echo ""
echo "  docker run -it --rm \\
    -p 9999:9999 \\
    --name $CONTAINER_NAME \\
    $DOCKER_IMAGE"
echo ""
echo "Or use this shortcut:"
echo ""
echo "  ./run-docker.sh run"
echo ""
