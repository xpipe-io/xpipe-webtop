#!/usr/bin/env bash

curl -fsSL https://x.ai/cli/install.sh | bash
sudo ln -sf "$HOME/.grok/bin/grok" /usr/local/bin/grok
grok --version
