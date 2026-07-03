#!/bin/bash

###############################################
# Androrat Server - Docker Launcher
# Handles X11 authorization and GUI display
###############################################

set -e

DOCKER_IMAGE="androrat:latest"
CONTAINER_PORT="9999"
HOST_PORT="${1:-9999}"

echo "=========================================="
echo "🚀 Androrat Server Launcher (Docker)"
echo "=========================================="
echo ""

# 1. Check if Docker image exists
if ! docker images | grep -q "$DOCKER_IMAGE"; then
    echo "❌ Docker image not found: $DOCKER_IMAGE"
    echo ""
    echo "Build it first with:"
    echo "  cd /home/radio-analyzer/Tools/androrat"
    echo "  docker build -t androrat:latest ."
    exit 1
fi

echo "✅ Docker image found"

# 2. Grant Docker X11 access
echo "🔧 Configuring X11 authorization..."
if command -v xhost &> /dev/null; then
    xhost +local:docker 2>/dev/null || true
    echo "✅ X11 access granted"
else
    echo "⚠️  xhost not found - X11 display may not work"
fi

# 3. Create X11 socket directory if it doesn't exist
if [ -S /tmp/.X11-unix/X0 ]; then
    echo "✅ X11 socket available"
else
    echo "⚠️  X11 socket not found - GUI may not display"
fi

echo ""
echo "=========================================="
echo "📡 Starting Androrat Server"
echo "=========================================="
echo ""
echo "Configuration:"
echo "  Port: $HOST_PORT"
echo "  Display: $DISPLAY"
echo ""
echo "Listening on port $HOST_PORT..."
echo "Android clients can connect to: <your-ip>:$HOST_PORT"
echo ""
echo "To stop: Press Ctrl+C"
echo ""

# 4. Run the container with X11 forwarding
docker run -it --rm \
  --name androrat-server \
  -p "$HOST_PORT:$CONTAINER_PORT" \
  -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
  -e DISPLAY="$DISPLAY" \
  -e QT_X11_NO_MITSHM=1 \
  androrat:latest

echo ""
echo "Server stopped."
