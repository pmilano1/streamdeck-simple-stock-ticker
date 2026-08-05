#!/bin/bash
# Simple Stock Ticker Plugin Launcher for macOS/Linux

# A failed cd here would run app.js from whatever directory Stream Deck
# happened to launch us in, so it must be fatal rather than ignored.
cd "$(dirname "$0")" || exit 1
node app.js "$@"

