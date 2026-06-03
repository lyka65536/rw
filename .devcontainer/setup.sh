#!/bin/bash
sudo apt update
sudo apt install -y openbox xterm tigervnc-standalone-server novnc websockify python3-numpy falkon libxcb-xinerama0 libxkbcommon-x11-0

sudo ln -sf /usr/share/novnc/vnc.html /usr/share/novnc/index.html

export DISPLAY=:0
export XDG_RUNTIME_DIR=/tmp/runtime-vscode
mkdir -p $XDG_RUNTIME_DIR

rm -f /tmp/.X0-lock /tmp/.X11-unix/X0
Xtigervnc :0 -geometry 1280x800 -depth 16 -SecurityTypes None &
sleep 2

openbox-session &

websockify --web=/usr/share/novnc 6080 localhost:5900 &

QTWEBENGINE_DISABLE_SANDBOX=1 QT_QUICK_BACKEND=software falkon --disable-gpu --disable-software-rasterizer &