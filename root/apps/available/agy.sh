#!/usr/bin/env bash

curl -fsSL https://antigravity.google/cli/install.sh | bash
sudo ln -sf "$HOME/.local/bin/agy" /usr/local/bin/agy
agy --version
