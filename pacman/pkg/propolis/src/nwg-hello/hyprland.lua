-- hl.env("XCURSOR_PATH", "/usr/share/icons:/home/tle/.local/share/icons")
hl.env("XCURSOR_THEME", "Catppuccin Mocha Lavender")
hl.env("HYPRCURSOR_THEME", "Catppuccin Mocha Lavender")
hl.config({
	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		disable_xdg_env_checks = true,
		disable_scale_notification = true,
	},
	input = {
		numlock_by_default = true,
	},
	animations = {
		enabled = false,
	},
})

local greeter_cmd = "nwg-hello 2> /dev/null; hyprctl dispatch 'hl.dsp.exit()'"
hl.on("hyprland.start", function()
	hl.exec_cmd(greeter_cmd)
end)
