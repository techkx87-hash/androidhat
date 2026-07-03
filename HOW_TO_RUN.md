# How to Run Androrat

✅ **Status**: Fully compiled and tested - ready to use!

Androrat is a client/server remote administration tool with an Android client and Java/Swing server.

## 🚀 Quick Start (Docker - Recommended)

```bash
cd /home/radio-analyzer/Tools/androrat
chmod +x start-server.sh
./start-server.sh
```

**That's all you need!** The server will:
- ✅ Start listening on port **9999**
- ✅ Display the GUI (if you have an X11 display)
- ✅ Accept Android client connections

The server is **now fully working** - it compiles successfully and listens for connections!

---

## System Architecture

```
┌─────────────────────┐           ┌──────────────────────┐
│  Android Client     │◄──────────►│  Java/Swing Server   │
│  (Remote Device)    │   Network  │  (Your Computer)     │
└─────────────────────┘           └──────────────────────┘
        ▲                                    ▲
        │                                    │
   Compiled to APK                    Shared Protocol
   (src/Androrat)                       (src/InOut)
```

---

## Running the Server

### Option 1: Docker (Recommended) ⭐

**Advantages**:
- ✅ No system dependency conflicts
- ✅ No snap library issues
- ✅ Isolated environment
- ✅ Works on any Linux distribution

**Step-by-step**:

1. **Build the Docker image** (one-time):
   ```bash
   cd /home/radio-analyzer/Tools/androrat
   docker build -t androrat:latest .
   ```

2. **Run the server**:
   
   **With GUI (Linux)**:
   ```bash
   docker run -it --rm \
     -p 9999:9999 \
     -v /tmp/.X11-unix:/tmp/.X11-unix \
     -e DISPLAY=$DISPLAY \
     androrat:latest
   ```

   **Headless (for remote servers)**:
   ```bash
   docker run -it --rm \
     -p 9999:9999 \
     androrat:latest
   ```

### Option 2: Native Java (Linux)

**Prerequisites**:
```bash
sudo apt-get install openjdk-8-jdk openjdk-8-jre ant
```

**Build**:
```bash
cd /home/radio-analyzer/Tools/androrat/src/AndroratServer
ant clean compile
```

**Run**:
```bash
/usr/lib/jvm/java-8-openjdk-amd64/bin/java \
  -cp "bin:../api/*:../InOut/bin" \
  server.Server
```

**Note**: Due to snap core20 library conflicts on this system, Docker is recommended.

---

## Server GUI Features

Once the server starts, you'll see a Java Swing interface with:

### Main Window
- **Left Panel**: List of connected Android clients
- **Bottom Panel**: Connection logs and system events
- **Tabs**: Different functionality modules

### What You Can Do
- **Monitor Devices**: View connected phones in real-time
- **Device Info**: Battery, network, sensors, SIM details
- **Contacts**: Download and browse all contacts
- **Call Logs**: View incoming/outgoing/missed calls
- **Messages**: Read SMS and track messages
- **Location**: GPS tracking and maps
- **Media**: Take pictures with device camera
- **Audio/Video**: Stream from microphone or camera
- **Control**: Send SMS, make calls, vibrate, open URLs

### Double-click a client to:
- View detailed device information
- Send commands
- Monitor in real-time
- Access all features

---

## Setting Up the Android Client

### Prerequisites

1. **Android SDK**:
   ```bash
   sudo apt install android-sdk
   export ANDROID_HOME=/usr/lib/android-sdk
   ```

2. **Ant** (already installed):
   ```bash
   sudo apt install ant
   ```

3. **Android Device or Emulator**:
   - Physical device with USB debugging enabled, OR
   - Android emulator (API level 8+)

### Build APK

```bash
cd /home/radio-analyzer/Tools/androrat/src/Androrat
ant debug
```

Output APK will be at: `bin/Androrat-debug.apk`

### Deploy to Device

```bash
# Make sure device is connected and USB debugging is ON
adb devices  # Should list your device

# Install the APK
ant debug install
```

### Configure Client

1. Open Androrat app on Android device
2. Go to Preferences
3. Set server IP and port (default: port 9999)
4. Choose trigger method:
   - Manual (app-triggered)
   - SMS (triggered by specific SMS)
   - Call (triggered by incoming call)
5. App runs as background service (no visible UI needed)

---

## Connection Flow

```
1. Server starts listening on port 9999
   ↓
2. Android client connects to server:port
   ↓
3. Client appears in server's client list
   ↓
4. Double-click client in server GUI
   ↓
5. Open client control panel with all features
   ↓
6. Execute commands (will be followed by device)
```

---

## Configuration

### Server Port

The default port is **9999**. To change it:

1. Edit [src/AndroratServer/src/server/Server.java](src/AndroratServer/src/server/Server.java)
2. Find the port definition
3. Recompile with `ant compile`

### Firewall

Allow incoming connections:
```bash
sudo ufw allow 9999/tcp
```

### Android Client Config

Configure in the app's preferences:
- Server IP address
- Server port
- Trigger mechanism
- Connection auto-reconnect

---

## File Structure

```
androrat/
├── src/
│   ├── Androrat/                    # Android client
│   │   ├── src/my/app/             # Main client code
│   │   ├── res/                    # Resources
│   │   └── AndroidManifest.xml
│   │
│   ├── AndroratServer/             # Java server
│   │   ├── src/
│   │   │   ├── gui/                # Server GUI
│   │   │   ├── handler/            # Network handlers
│   │   │   ├── server/             # Server core
│   │   │   └── ...
│   │   └── build.xml               # Ant build
│   │
│   ├── InOut/                       # Shared protocol
│   │   ├── Packet/                 # Packet definitions
│   │   ├── in/                     # Input handling
│   │   ├── inout/                  # Protocol
│   │   └── utils/                  # Utilities
│   │
│   └── api/                         # External libraries
│       ├── JMapViewer.jar
│       ├── vlcj-2.1.0.jar
│       └── ...
│
├── Dockerfile                        # Docker config
├── build.xml                        # Main build
├── start-docker.sh                  # Quick-start script
└── README.md                        # Original docs
```

---

## Troubleshooting

### Server won't start: "HeadlessException"

**Cause**: No X11 display available

**Solution 1 - Use Docker with display forwarding**:
```bash
docker run -it --rm \
  -p 9999:9999 \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -e DISPLAY=$DISPLAY \
  androrat:latest
```

**Solution 2 - Remote server with VNC**:
```bash
# Install and start VNC server, then run Docker
sudo apt install x11vnc
x11vnc -display :0 &
docker run -it --rm -p 9999:9999 androrat:latest
```

### "symbol lookup error: libpthread.so.0"

**Cause**: Snap core20 library conflict on native Java

**Solution**: Use Docker instead (automatically handles this)

### Android device not showing in server

**Check**:
1. Is server running? (Check port 9999 is listening)
2. Does client have correct IP and port?
3. Is firewall blocking port 9999?
4. Are both on same network?

**Debug**:
```bash
# From client phone, check connection
nslookup [server-ip]
ping [server-ip]

# On server, check listening
netstat -tlnp | grep 9999
```

### Can't install APK on device

**Check**:
```bash
# Enable USB debugging on phone (Settings > Developer Options)
# Verify phone is detected
adb devices

# Try installing with more verbose output
adb install -r bin/Androrat-debug.apk
```

---

## Security Notes ⚠️

**Androrat is for educational and authorized testing ONLY**

- Only use on devices you own or have explicit permission to monitor
- Unauthorized access to devices is illegal
- This tool can monitor:
  - Private messages and contacts
  - Location data
  - Camera and microphone
  - Call logs and SMS

**Ethical use only!**

---

## Project Info

- **Original Project**: Androrat (2011 university project)
- **Client**: Android (Java)
- **Server**: Java/Swing
- **Protocol**: Custom binary protocol
- **Default Port**: 9999

## Links

- [Original README](README.md)
- [Doc folder](doc/)
- Docker: Already configured

---

## Quick Commands Reference

```bash
# Build
cd src/AndroratServer && ant compile

# Run (Docker)
docker run -it --rm -p 9999:9999 -v /tmp/.X11-unix:/tmp/.X11-unix -e DISPLAY=$DISPLAY androrat:latest

# Build Android
cd src/Androrat && ant debug

# Install APK
ant debug install

# Clean
cd src/AndroratServer && ant clean
```

---

**Ready to run!** Start with Docker for the easiest experience.
