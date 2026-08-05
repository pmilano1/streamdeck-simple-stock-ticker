#!/bin/bash
# Simple Stock Ticker Plugin Launcher for macOS/Linux

# A failed cd here would run app.js from whatever directory Stream Deck
# happened to launch us in, so it must be fatal rather than ignored.
cd "$(dirname "$0")" || exit 1

# Stream Deck does not inherit the user's full PATH, so add common node install locations
export PATH="/usr/local/bin:/opt/homebrew/bin:$HOME/.volta/bin:$HOME/.fnm/bin:$PATH"

# nvm keeps each version in its own directory and exports nothing to us, so the
# right one has to be found.
if [ -d "$HOME/.nvm/versions/node" ]; then
  if [ -n "${NVM_BIN:-}" ] && [ -x "$NVM_BIN/node" ]; then
    # nvm sets NVM_BIN for the ACTIVE version. Believe it over guessing.
    export PATH="$NVM_BIN:$PATH"
  else
    # Otherwise take the highest version, sorted NUMERICALLY per component.
    #
    # Not `ls -v`: that is version-sort on GNU, but on macOS -v is an unrelated
    # flag ("force unedited printing of non-graphic characters"). There it
    # succeeds and returns plain ALPHABETICAL order, so with v18/v20/v22/v8
    # present it selects v8 -- the wrong node, silently, on the platform most
    # Stream Deck users are on.
    #
    # `sort -V` is no good either; it is a GNU extension macOS lacks.
    NVM_NODE=$(
      find "$HOME/.nvm/versions/node" -maxdepth 1 -mindepth 1 -type d -name 'v*' 2>/dev/null |
        sed 's#.*/v##' |
        sort -t. -k1,1n -k2,2n -k3,3n |
        tail -1
    )
    [ -n "$NVM_NODE" ] && export PATH="$HOME/.nvm/versions/node/v$NVM_NODE/bin:$PATH"
  fi
fi

node app.js "$@"
