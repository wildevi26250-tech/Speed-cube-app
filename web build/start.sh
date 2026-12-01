#!/bin/bash
set -e

rm -rf /tmp/.X*-lock /tmp/.X11-unix

Xvnc :0 -geometry 1280x720 -depth 24 -SecurityTypes None -AlwaysShared -AcceptSetDesktopSize=1 -rfbport 5900 &
export DISPLAY=:0
sleep 2

openbox &

websockify --web=/usr/share/novnc/ ${PORT:-8080} localhost:5900 &

python3 /app/main.py
