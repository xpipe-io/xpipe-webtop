#!/usr/bin/env bash

sudo install -d -m 0755 /etc/apt/keyrings
sudo curl -fsSL https://downloads.claude.ai/keys/claude-code.asc -o /etc/apt/keyrings/claude-code.asc
echo "deb [signed-by=/etc/apt/keyrings/claude-code.asc] https://downloads.claude.ai/claude-code/apt/stable stable main" | sudo tee /etc/apt/sources.list.d/claude-code.list
sudo apt-get update
sudo apt-get install -y claude-code
claude --version
# The package does not create the config directory until the first launch, but integrations like herdr require it to exist
mkdir -p "${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
