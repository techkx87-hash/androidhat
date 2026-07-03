#!/bin/bash

# Androrat Server Runner Script
# This script helps run the Androrat server without snap library conflicts

echo "========================================"
echo "Androrat Server Setup & Run"
echo "========================================"

ANDRORAT_HOME="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
JAVA_8="/usr/lib/jvm/java-8-openjdk-amd64/bin/java"

# Check if Java 8 is available
if [ ! -f "$JAVA_8" ]; then
    echo "❌ Java 8 not found. Installing..."
    sudo apt-get update
    sudo apt-get install -y openjdk-8-jdk openjdk-8-jre
fi

# Navigate to server directory
cd "$ANDRORAT_HOME/src/AndroratServer" || exit 1

# Compile if not already compiled
if [ ! -d "bin" ] || [ ! -d "../InOut/bin" ]; then
    echo "📦 Compiling project..."
    ant clean && ant compile
    if [ $? -ne 0 ]; then
        echo "❌ Compilation failed!"
        exit 1
    fi
fi

echo ""
echo "========================================"
echo "✅ Androrat Server Ready to Run"
echo "========================================"
echo ""
echo "Starting server..."
echo ""

# Try to run with Java 8
$JAVA_8 -cp "bin:../api/*:../InOut/bin" server.Server

# If that fails due to snap, offer Docker alternative
if [ $? -ne 0 ]; then
    echo ""
    echo "❌ Failed to run with system Java (snap library conflict detected)"
    echo ""
    echo "SOLUTION: Use Docker instead"
    echo "  $ cd $ANDRORAT_HOME"
    echo "  $ docker build -t androrat ."
    echo "  $ docker run -p 9999:9999 androrat"
    echo ""
fi
