#!/bin/bash
set -e

Xvnc :0 -geometry 1280x720 -depth 24 -SecurityTypes None -AlwaysShared -AcceptSetDesktopSize=1 -rfbport 5900 &
export DISPLAY=:0
sleep 1

openbox &

websockify --web=/usr/share/novnc/ ${PORT:-8080} localhost:5900 &

python3 main.py
