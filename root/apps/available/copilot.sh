#!/usr/bin/env bash

curl -fsSL https://gh.io/copilot-install | bash
sudo ln -sf "$HOME/.local/bin/copilot" /usr/local/bin/copilot
copilot --version
