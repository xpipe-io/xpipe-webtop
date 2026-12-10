#!/usr/bin/env bash

curl -fsSL https://junie.jetbrains.com/install.sh | bash
sudo ln -sf "$HOME/.local/bin/junie" /usr/local/bin/junie
junie --version
