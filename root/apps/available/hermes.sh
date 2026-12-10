#!/usr/bin/env bash

curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh | bash -s -- --non-interactive --skip-browser --skip-computer-use
sudo ln -sf "$HOME/.local/bin/hermes" /usr/local/bin/hermes
hermes --version
