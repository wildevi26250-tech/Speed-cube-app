#!/bin/bash
set -e

rm -rf /tmp/.X*-lock /tmp/.X11-unix

Xvnc :0 -geometry 1280x720 -depth 16 -FrameRate 15 \
  -SecurityTypes None -AlwaysShared -AcceptSetDesktopSize=1 \
  -BlacklistTimeout=0 -rfbport 5900 &
export DISPLAY=:0

for i in $(seq 1 20); do
  if xdpyinfo -display :0 >/dev/null 2>&1; then
    break
  fi
  sleep 0.2
done

websockify --web=/usr/share/novnc/ 0.0.0.0:${PORT:-8080} 127.0.0.1:5900 &

exec python3 -O /app/main.py
