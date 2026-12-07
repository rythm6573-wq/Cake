#!/usr/bin/env bash
# One command: installs everything and renders the finished video to cake.mp4
set -e
if command -v apt-get >/dev/null 2>&1; then
  sudo apt-get update -y >/dev/null 2>&1 || true
  sudo apt-get install -y libnss3 libdbus-1-3 libatk1.0-0 libatk-bridge2.0-0 libasound2t64 libxrandr2 libxkbcommon-dev libxfixes3 libxcomposite1 libxdamage1 libgbm-dev libcups2 >/dev/null 2>&1 || \
  sudo apt-get install -y libnss3 libdbus-1-3 libatk1.0-0 libatk-bridge2.0-0 libasound2 libxrandr2 libxkbcommon-dev libxfixes3 libxcomposite1 libxdamage1 libgbm-dev libcups2 >/dev/null 2>&1 || true
fi
npm install --no-audit --no-fund
VIDEO=05_cake_power npx remotion render src/index.ts Preview cake.mp4 --gl=swangle
echo "DONE -> cake.mp4"
