#!/usr/bin/env bash

curl -sSL https://pkgs.netbird.io/debian/public.key | sudo gpg --yes --dearmor --output /usr/share/keyrings/netbird-archive-keyring.gpg
echo 'deb [signed-by=/usr/share/keyrings/netbird-archive-keyring.gpg] https://pkgs.netbird.io/debian stable main' | sudo tee /etc/apt/sources.list.d/netbird.list
sudo apt-get update
sudo apt-get install -y netbird
netbird version

# The package sets up and starts its own service, which does not come back after a container restart.
# Remove it so that only the s6 service manages the daemon
sudo netbird service stop || true
sudo netbird service uninstall

sudo touch "/etc/s6-overlay/s6-rc.d/user/contents.d/netbirdd"
sudo s6-rc -u change netbirdd
