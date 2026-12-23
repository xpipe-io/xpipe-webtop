#!/usr/bin/env bash

curl -fsSL https://app.warp.dev/download/agent-cli | bash
sudo ln -sf "$HOME/.local/bin/warp" /usr/local/bin/warp
warp --version
