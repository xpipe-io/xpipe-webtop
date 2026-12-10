#!/usr/bin/env bash

curl -fsSL https://chatgpt.com/codex/install.sh | CODEX_NON_INTERACTIVE=1 sh
sudo ln -sf "$HOME/.local/bin/codex" /usr/local/bin/codex
codex --version
