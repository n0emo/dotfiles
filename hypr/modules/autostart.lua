-- Autostart (replaces exec-once; runs once at compositor start)
local v = require("vars")

hl.on("hyprland.start", function()
	hl.exec_cmd("waybar & dunst & wpaperd &")
	hl.exec_cmd("copyq --start-server &")
	hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1 &")
	hl.exec_cmd("gammastep -l 56:30 &")

	hl.exec_cmd("obsidian &")
	hl.exec_cmd("telegram-desktop &")
	hl.exec_cmd(v.terminal .. " &")
	hl.exec_cmd("zen-browser &")

	hl.exec_cmd("hyprctl setcursor Adwaita 24")
	hl.exec_cmd('gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"') -- for GTK4 apps
end)
