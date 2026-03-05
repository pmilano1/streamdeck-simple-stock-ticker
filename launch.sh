#!/bin/bash
# Simple Stock Ticker Plugin Launcher for macOS/Linux

cd "$(dirname "$0")"

# Stream Deck does not inherit the user's full PATH, so add common node install locations
export PATH="/usr/local/bin:/opt/homebrew/bin:$HOME/.volta/bin:$HOME/.fnm/bin:$PATH"

# nvm: find the active version directory and prepend it
if [ -d "$HOME/.nvm/versions/node" ]; then
  NVM_NODE=$(ls -v "$HOME/.nvm/versions/node" 2>/dev/null | tail -1)
  [ -n "$NVM_NODE" ] && export PATH="$HOME/.nvm/versions/node/$NVM_NODE/bin:$PATH"
fi

node app.js "$@"

