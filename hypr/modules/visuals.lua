-- Look and feel
hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 10,
		border_size = 1,
		col = {
			active_border = "0xff7e9cd8",
			inactive_border = "0xff54546d",
		},
		layout = "dwindle",
		-- See https://wiki.hypr.land/configuring/extra/tearing/ before enabling
		allow_tearing = false,
	},

	decoration = {
		rounding = 15,
		blur = {
			enabled = true,
			size = 1,
			passes = 1,
		},
	},

	animations = {
		enabled = true,
	},

	misc = {
		force_default_wallpaper = -1, -- 0 or 1 disables the anime mascot wallpapers
	},
})

-- Some default animations, see https://wiki.hypr.land/configuring/core/animations/
hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "myBezier" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border", enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "default" })
