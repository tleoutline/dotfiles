hl.window_rule({
	name = "xwayland-video-bridge-fixes",
	match = {
		class = "xwaylandvideobridge",
	},

	no_initial_focus = true,
	no_focus = true,
	no_anim = true,
	no_blur = true,
	max_size = { 1, 1 },
	opacity = 0.0,
})

hl.window_rule({
	name = "picture-in-picture",
	match = {
		title = [[[Pp]icture\W*in\W*[Pp]icture]],
	},
	float = true,
	pin = true,
	no_initial_focus = true,
})

hl.window_rule({
	name = "hyprland-picker",
	match = {
		class = "hyprland-share-picker",
	},
	float = true,
})

hl.window_rule({
	name = "twintail-launcer",
	match = {
		class = "twintaillauncher",
	},
	float = true,
	workspace = "4",
})

hl.window_rule({
	name = "steam",
	match = {
		class = "steam",
	},
	workspace = "4",
})

hl.window_rule({
	name = "steam-floating",
	match = {
		class = "steam",
		title = "Friends List|Steam Settings",
	},
	float = true,
})

hl.window_rule({
	name = "heartopia",
	match = {
		title = "Heartopia",
	},
	fullscreen = true,
})

hl.window_rule({
	name = "zen-browser",
	match = {
		class = "zen",
	},
	workspace = "2",
	-- no_blur = true,
})

hl.window_rule({
	name = "discord",
	match = {
		class = "[Dd]iscord|vesktop",
	},
	workspace = "3",
	-- no_blur = true,
})

hl.window_rule({
	name = "spotify",
	match = {
		class = "Spotify",
	},
	no_blur = true,
})

hl.window_rule({
	name = "xwayland-video-bridge-fixes",
	match = {
		class = "xwaylandvideobridge",
	},

	no_initial_focus = true,
	no_focus = true,
	no_anim = true,
	no_blur = true,
	max_size = { 1, 1 },
	opacity = 0.0,
})

-- hl.workspace_rule({ workspace = "2", layout = "master" })

hl.layer_rule({
	match = { namespace = "launcher" },
	animation = "popin",
	blur = true,
})

hl.layer_rule({
	match = { namespace = "fabric" },
	animation = "fade-in",
	blur = true,
	ignore_alpha = 0.1,
})

hl.layer_rule({
	match = { namespace = "quickshell" },
	animation = "fade-in",
	blur = true,
	ignore_alpha = 0.1,
})

hl.layer_rule({
	match = { namespace = "walker" },
	blur = true,
	ignore_alpha = 0.5,
})

hl.layer_rule({
	match = { namespace = "hyprpicker" },
	no_anim = true,
	blur = false,
})

hl.layer_rule({
	match = { namespace = "notifications" },
	animation = "slide right",
})

hl.layer_rule({
	match = { namespace = "waybar" },
	animation = "slide top",
	blur = true,
	ignore_alpha = 0.1,
})

hl.layer_rule({
	match = { namespace = "swaync-notification-window" },
	animation = "slide right",
	blur = true,
	blur_popups = true,
	ignore_alpha = 0.1,
})

hl.layer_rule({
	match = { namespace = "swaync-control-center" },
	animation = "slide right",
	blur = true,
	blur_popups = true,
	ignore_alpha = 0.1,
})

hl.layer_rule({
	match = { namespace = "logout_dialog" },
	animation = "fade",
	blur = true,
	ignore_alpha = 0.1,
})

hl.layer_rule({
	match = { namespace = "selection" },
	no_anim = true,
})
