#!/bin/sh
cat >> /etc/skel/.config/hypr/hyprland.lua <<'EOF'

local ayuda = "kitty --class atajos less /usr/share/nachito/atajos.txt"
hl.bind("SUPER + F1", hl.dsp.exec_cmd(ayuda))
hl.window_rule({ match = { class = "atajos" }, float = true })
hl.on("hyprland.start", function() hl.exec_cmd(ayuda) end)
EOF
