#!/usr/bin/env bash

curl -fsSL https://opencode.ai/v2/install | bash
sudo ln -sf "$HOME/.opencode/bin/opencode" /usr/local/bin/opencode
opencode --version
