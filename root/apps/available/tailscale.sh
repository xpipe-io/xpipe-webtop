#!/usr/bin/env bash

. /etc/os-release
curl -fsSL "https://pkgs.tailscale.com/stable/${ID?}/${VERSION_CODENAME?}.noarmor.gpg" | sudo tee /usr/share/keyrings/tailscale-archive-keyring.gpg >/dev/null
curl -fsSL "https://pkgs.tailscale.com/stable/${ID?}/${VERSION_CODENAME?}.tailscale-keyring.list" | sudo tee /etc/apt/sources.list.d/tailscale.list
sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt install -y tailscale
tailscale --version

sudo touch "/etc/s6-overlay/s6-rc.d/user/contents.d/tailscaled" "/etc/s6-overlay/s6-rc.d/user/contents.d/tailscale-dns"
sudo s6-rc -u change tailscaled tailscale-dns
