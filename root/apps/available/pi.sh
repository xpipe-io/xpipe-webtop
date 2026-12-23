#!/usr/bin/env bash

# The install script requires Node.js and is interactive, so use the standalone build
if [ "$(dpkg --print-architecture)" = "amd64" ]; then PLATFORM="x64"; else PLATFORM="arm64"; fi
sudo rm -rf /opt/pi
curl -fsSL "https://github.com/earendil-works/pi/releases/latest/download/pi-linux-$PLATFORM.tar.gz" | sudo tar -xz --no-same-owner -C /opt
sudo ln -sf /opt/pi/pi /usr/local/bin/pi
pi --version
