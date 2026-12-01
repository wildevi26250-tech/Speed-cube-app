#!/bin/bash
set -e

Xvfb :0 -screen 0 1280x720x24 &
export DISPLAY=:0
sleep 1

openbox &

x11vnc -display :0 -forever -nopw -shared -rfbport 5900 &

websockify --web=/usr/share/novnc/ ${PORT:-8080} localhost:5900 &

python3 main.py
