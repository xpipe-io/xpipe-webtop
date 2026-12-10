#!/usr/bin/env bash

if [ "$(dpkg --print-architecture)" = "amd64" ]; then PLATFORM="amd64"; else PLATFORM="arm64"; fi

if [ "$PLATFORM" = "amd64" ]; then
  curl -L "https://bitwarden.com/download/?app=desktop&platform=linux&variant=deb" -o bw.deb
  sudo apt install -y ./bw.deb
  rm bw.deb
  sudo rm -f /usr/bin/bitwarden
  echo -e '#!/bin/bash\n/opt/Bitwarden/bitwarden --no-sandbox "$@"' | sudo tee /usr/bin/bitwarden
  sudo chmod a+x /usr/bin/bitwarden
  sudo sed -i 's#Exec=/opt/Bitwarden/bitwarden#Exec=/usr/bin/bitwarden#g' "/usr/share/applications/bitwarden.desktop"
else
  echo "The Bitwarden desktop app is not available as a package for $PLATFORM. Installing the CLI only ..."
fi

# The download page only links the amd64 build, the arm64 build is published next to it in the same release
CLI_URL="$(curl -fsS -o /dev/null -w '%{redirect_url}' "https://bitwarden.com/download/?app=cli&platform=linux")"
if [ "$PLATFORM" = "arm64" ]; then
  CLI_URL="${CLI_URL/-linux-/-linux-arm64-}"
fi
curl -fL "$CLI_URL" -o bw-cli.zip
unzip -o bw-cli.zip
sudo install -o root -g root -m 0755 bw /usr/local/bin/bw
rm bw bw-cli.zip
bw --version
