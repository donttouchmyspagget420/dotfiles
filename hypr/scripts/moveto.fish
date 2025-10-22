#!/usr/bin/fish

set active (hyprctl activeworkspace -j | jq -r '.name')
set next_workspace (math "$active + 1")
hyprctl dispatch movetoworkspace $next_workspace
