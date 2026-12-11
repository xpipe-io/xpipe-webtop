#!/usr/bin/env bash

# Keep the installation and the tool store on the container file system instead of the home directory.
# The home directory can be a bind mount from a Windows or macOS host, which causes two problems:
# - It is very slow for the many small files of the installation. The gateway of hermes then takes
#   longer to start than its clients wait for it, so they fail with a connection timeout
# - The tool store contains a bundled python with file names that only differ in case, which breaks
#   on a case-insensitive file system
INSTALL_DIR="/opt/hermes/hermes-agent"
TOOLS_DIR="/opt/hermes/tools"
TOOLS_LINK="$HOME/.hermes/tools"
sudo mkdir -p "$TOOLS_DIR"
sudo chown "$(id -u):$(id -g)" "$(dirname "$INSTALL_DIR")" "$TOOLS_DIR"
mkdir -p "$HOME/.hermes"
if [[ -d "$TOOLS_LINK" && ! -L "$TOOLS_LINK" ]]; then
  # A store of a previous installation, the installer downloads it again
  rm -rf "$TOOLS_LINK"
fi
ln -sfn "$TOOLS_DIR" "$TOOLS_LINK"
# An installation in the home directory from a previous version of this script.
# The installer does not replace launchers that point to a different installation, so they have to go as well
OLD_INSTALL_DIR="$HOME/.hermes/hermes-agent"
rm -rf "$OLD_INSTALL_DIR"
for LAUNCHER in "$HOME/.local/bin"/hermes*; do
  if [[ -L "$LAUNCHER" && "$(readlink "$LAUNCHER")" == "$OLD_INSTALL_DIR/"* ]]; then
    rm -f "$LAUNCHER"
  elif [[ -f "$LAUNCHER" ]] && grep -q -F "$OLD_INSTALL_DIR/" "$LAUNCHER"; then
    rm -f "$LAUNCHER"
  fi
done

curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh | bash -s -- --non-interactive --skip-browser --skip-computer-use --dir "$INSTALL_DIR"
sudo ln -sf "$HOME/.local/bin/hermes" /usr/local/bin/hermes
hermes --version
