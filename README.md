# Guitar Rig 5 VNC Controller

A bash script to run Native Instruments Guitar Rig 5 via Wine with VNC/noVNC web access and USB foot pedal control.

## Overview

This script sets up a complete environment for running Guitar Rig 5 in a headless or remote setup:
- Launches TigerVNC X server
- Provides web-based VNC access via noVNC
- Runs Guitar Rig 5 through Wine
- Maps USB foot pedal inputs to Guitar Rig controls

## Prerequisites

- **TigerVNC**: X server with VNC capabilities
- **noVNC**: Web-based VNC client (typically installed in `/usr/share/novnc`)
- **websockify**: WebSocket-to-TCP proxy
- **Wine**: Windows compatibility layer
- **xdotool**: X11 automation tool
- **evtest**: Input device event monitor
- **Guitar Rig 5**: Installed in Wine (default path: `~/.wine/drive_c/Program Files/Native Instruments/Guitar Rig 5/`)
- **USB Foot Pedal**: PCsensor FootSwitch (device: `/dev/input/by-id/usb-PCsensor_FootSwitch-event-kbd`)

## Installation

### Install dependencies (Debian/Ubuntu):
```bash
sudo apt-get update
sudo apt-get install tigervnc-standalone-server novnc websockify wine xdotool evtest
```

### Install Guitar Rig 5:
Follow Native Instruments installation instructions using Wine.

## Usage

```bash
chmod +x guitar-rig-vnc.sh
./guitar-rig-vnc.sh
```

The script will:
1. Start a VNC server on display `:99` (port 5999)
2. Launch noVNC web interface on port 6080
3. Start Guitar Rig 5 via Wine
4. Begin monitoring the foot pedal for input

### Accessing the Interface

Once running, access Guitar Rig 5 via your web browser:
```
http://localhost:6080/vnc.html
```

## Configuration

You can modify these variables at the top of the script:

- `DISPLAY_NUM`: X display number (default: 99)
- `GEOMETRY`: VNC resolution (default: 1024x1450 to fit GR5)
- `DEPTH`: Color depth (default: 24)
- `WEB_PORT`: noVNC web interface port (default: 6080)
- `PEDAL_DEVICE`: Path to foot pedal device

## Foot Pedal Control

The script monitors the USB foot pedal and triggers the 'x' key in Guitar Rig when the 'B' button is pressed. This can be used to toggle effects or change presets within Guitar Rig.

To customize the key binding, modify the following line:
```bash
DISPLAY=:$DISPLAY_NUM xdotool key x
```

## Notes

- The VNC server runs with `-localhost` flag for security (only accessible locally). Remove this flag if you need remote access.
- Wine debug output is disabled (`WINEDEBUG=-all`) to reduce console noise.

## Troubleshooting

- **VNC port already in use**: Change `DISPLAY_NUM` to a different value
- **Foot pedal not detected**: Check device path with `ls /dev/input/by-id/`
- **Guitar Rig not found**: Update the path to match your installation
- **Permission denied on foot pedal**: You may need to add your user to the `input` group: `sudo usermod -a -G input $USER`

## License

This script is provided as-is for personal use.
