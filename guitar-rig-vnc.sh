#!/bin/bash

DISPLAY_NUM=99
GEOMETRY="1024x1450"
DEPTH=24
VNC_PORT=$((5900 + DISPLAY_NUM))
WEB_PORT=6080

export DISPLAY=:$DISPLAY_NUM

# Start TigerVNC (X server + VNC).
Xtigervnc :$DISPLAY_NUM \
    -geometry $GEOMETRY \
    -depth $DEPTH \
    -localhost \
    -SecurityTypes None &

# Give X time to come up.
sleep 2

# Start a lightweight window manager.
fluxbox &

# Start noVNC.
websockify --web /usr/share/novnc $WEB_PORT localhost:$VNC_PORT &

echo "VNC port: $VNC_PORT"
echo "Web UI : http://localhost:$WEB_PORT/vnc.html"

export WINEDEBUG=-all

# Start Guitar Rig.
wine "$HOME/.wine/drive_c/Program Files/Native Instruments/Guitar Rig 5/Guitar Rig 5.exe" &

# Wait for Guitar Rig to launch completely.
sleep 3

# Remove the warning (dual gr5 instance running) when it boots.
DISPLAY=:$DISPLAY_NUM xdotool key Return
# Focus on the Guitar Rig window since "xdotool windowactivate" does not
# work inside this environment.
DISPLAY=:$DISPLAY_NUM xdotool click 1

# Monitor foot pedal and send 'x' key to Guitar Rig when pressed.
PEDAL_DEVICE="/dev/input/by-id/usb-PCsensor_FootSwitch-event-kbd"
evtest --grab "$PEDAL_DEVICE" | while read -r line; do
  if echo "$line" | grep -q "EV_KEY.*KEY_B.*value 1"; then
    DISPLAY=:$DISPLAY_NUM xdotool key x
  fi
done
