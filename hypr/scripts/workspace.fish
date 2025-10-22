#!/usr/bin/fish

set active (hyprctl activeworkspace -j | jq -r '.name')
set previous_workspace (math "$active + 1")
hyprctl dispatch workspace $previous_workspace
