#!/usr/bin/env bash

set -euo pipefail

DEVDIR="$HOME/dev"

# detect current workspace
CURRENT_WS=$(hyprctl activeworkspace | grep "workspace ID" | awk '{print $3}')

CHROMIUM_WS=$((CURRENT_WS + 1))
FIREFOX_WS=$((CURRENT_WS + 2))

# open vscode and foot on current workspace
hyprctl dispatch exec "[workspace $CURRENT_WS silent] code $DEVDIR"
hyprctl dispatch exec "[workspace $CURRENT_WS silent] foot --working-directory $DEVDIR"

# browsers on their own workspaces
hyprctl dispatch exec "[workspace $CHROMIUM_WS silent] chromium"
hyprctl dispatch exec "[workspace $FIREFOX_WS silent] firefox-developer-edition"

# small delay so windows exist
sleep 1

# focus foot and make it a thin bottom pane
hyprctl dispatch workspace "$CURRENT_WS"
hyprctl dispatch focuswindow "class:^(foot)$"
hyprctl dispatch togglesplit
hyprctl dispatch splitratio 0.80
