#!/usr/bin/env bash

sudo apt-get update
sudo apt-get install -y wireguard-tools
wg --version

# wg-quick requires resolvconf for configurations with a DNS entry.
# Ubuntu only provides it through systemd-resolved, which does not work in a container, so use our own replacement
if ! command -v resolvconf > /dev/null; then
  sudo install -m 755 /apps/wireguard/resolvconf /usr/local/bin/resolvconf
  # Restores the DNS configuration on startup if the container was stopped while a tunnel was active
  sudo touch "/etc/s6-overlay/s6-rc.d/user/contents.d/wireguard-dns"
fi
