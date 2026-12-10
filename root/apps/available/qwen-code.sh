#!/usr/bin/env bash

curl -fsSL https://qwen-code-assets.oss-cn-hangzhou.aliyuncs.com/installation/install-qwen-standalone.sh | bash
sudo ln -sf "$HOME/.local/bin/qwen" /usr/local/bin/qwen
qwen --version
