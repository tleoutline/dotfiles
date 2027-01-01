local mainMod = "SUPER"
local scriptDir = "~/.config/hypr/scripts/"
local assetDir = "~/.config/hypr/asset/"
local discordClassRegex = "class:^([Dd]iscord|vesktop)$"

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind("ALT + F4", hl.dsp.window.close())
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(scriptDir .. "logout_menu.sh"), {
	locked = true,
})
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("dolphin"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("walker -m clipboard"))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pseudo("toggle")) --- pseudo window keeps its floating size when tiled
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd("walker -m windows --minheight 50"))
hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.window.pin({ action = "toggle" }))
hl.bind(mainMod .. " + CTRL + SPACE", function()
	local w = hl.get_active_window()
	local focus = "floating"
	if w ~= nil and w.floating then
		focus = "tiled"
	end
	hl.dispatch(hl.dsp.focus({ window = focus }))
end)
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -anf hex -s 2.5"))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(scriptDir .. "ocr.sh"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(scriptDir .. "screenshot.sh --select"))
hl.bind("PRINT", hl.dsp.exec_cmd(scriptDir .. "screenshot.sh --full"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("swaync-client -t"))
hl.bind("ALT + TAB", hl.dsp.window.cycle_next())
hl.bind("ALT + SHIFT + TAB", hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", actione = "toggle" }))
-- hl.bind("F11", hl.dsp.window.fullscreen({ mode = "fullscreen", actione = "toggle" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(scriptDir .. "switch_lang.sh"))
hl.bind("CTRL + SHIFT + ESCAPE", hl.dsp.exec_cmd("kitty btop"))

-- hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("SUDO_ASKPASS=" .. scriptDir .. "askpass-fuzzel walker "))
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("walker"))
hl.bind(
	mainMod .. " + D",
	hl.dsp.exec_cmd("SUDO_ASKPASS=" .. scriptDir .. "askpass-fuzzel walker -m runner --maxheight 200")
)
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("walker -m bluetooth --minheight 50"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("walker -m menus:wifi --minheight 50"))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd("pwvucontrol"))
hl.bind(mainMod .. " + CTRL + SHIFT + A", hl.dsp.exec_cmd("walker -m wireplumber --minheight 50"))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("wayscriber --daemon-toggle"))
-- hl.bind(mainMod .. " + F2", hl.dsp.global("wayscriber:toggle-overlay"))
hl.bind("F6", function()
	local wayscriber_active = hl.get_layers({ namespace = "wayscriber" })
	if next(wayscriber_active) ~= nil then
		hl.dispatch(hl.dsp.exec_cmd("wayscriber --light-toggle"))
		return { ok = true }
	else
		return { ok = false }
	end
end, { auto_consuming = true })
-- GPU screen recorder keybind
hl.bind(mainMod .. " + F10", hl.dsp.exec_cmd(scriptDir .. "gsr-util.zsh --save-replay"))
hl.bind(mainMod .. " + SHIFT + F10", hl.dsp.exec_cmd(scriptDir .. "gsr-util.zsh -i"))
hl.bind(mainMod .. " + F11", hl.dsp.exec_cmd(scriptDir .. "gsr-util.zsh --start-stop-replay"))

hl.bind(
	"XF86Launch7",
	hl.dsp.send_shortcut({
		mods = "CTRL+SHIFT",
		key = "M",
		window = discordClassRegex,
	}),
	{
		ignore_mods = true,
		description = "mute discord",
	}
)
hl.bind(
	"XF86Launch8",
	hl.dsp.send_shortcut({
		mods = "CTRL+SHIFT",
		key = "D",
		window = discordClassRegex,
	}),
	{
		ignore_mods = true,
		description = "deafen discord",
	}
)
hl.bind(
	"XF86Launch9",
	hl.dsp.exec_cmd(scriptDir .. "volume.sh --toggle-mic"),
	{ ignore_mods = true, description = "toggle microphone" }
)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +10%"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(scriptDir .. "volume.sh --inc"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(scriptDir .. "volume.sh --dec"), { locked = true, repeating = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(scriptDir .. "volume.sh --toggle"))

hl.bind(mainMod .. " + G", hl.dsp.group.toggle())
hl.bind(mainMod .. " + SHIFT + G", hl.dsp.group.lock())
hl.bind(mainMod .. " + semicolon", hl.dsp.window.move({ out_of_group = true }))
hl.bind(mainMod .. " + bracketleft", hl.dsp.group.next())
hl.bind(mainMod .. " + bracketright", hl.dsp.group.prev())

-- Move window (Move window within group)
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "l", group_aware = true }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "d", group_aware = true }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "u", group_aware = true }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "r", group_aware = true }))

-- Move workspace
hl.bind(mainMod .. " + CTRL + SHIFT + left", hl.dsp.workspace.move({ monitor = "l" }))
hl.bind(mainMod .. " + CTRL + SHIFT + down", hl.dsp.workspace.move({ monitor = "d" }))
hl.bind(mainMod .. " + CTRL + SHIFT + up", hl.dsp.workspace.move({ monitor = "u" }))
hl.bind(mainMod .. " + CTRL + SHIFT + right", hl.dsp.workspace.move({ monitor = "r" }))

-- Move focus
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "l" }), { submap_universal = true })
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "r" }), { submap_universal = true })
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "u" }), { submap_universal = true })
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "d" }), { submap_universal = true })
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }), { submap_universal = true })
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "d" }), { submap_universal = true })
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "u" }), { submap_universal = true })
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }), { submap_universal = true })

-- Switch workspaces
for i = 0, 9 do
	local key = tostring(i)
	local workspace = tostring(i == 0 and 10 or i)
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = workspace }))
end

-- Move active window to a workspace
for i = 0, 9 do
	local key = tostring(i)
	local workspace = tostring(i == 0 and 10 or i)
	hl.bind(
		mainMod .. " + SHIFT + " .. key,
		hl.dsp.window.move({
			workspace = workspace,
			follow = true,
		})
	)
end
hl.bind(mainMod .. " + SHIFT + bracketright", hl.dsp.window.move({ workspace = "r+1" }))
hl.bind(mainMod .. " + SHIFT + bracketleft", hl.dsp.window.move({ workspace = "r-1" }))

-- Scroll through workspaces
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
-- hl.bind(mainMod .. " + bracketleft", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
-- hl.bind(mainMod .. " + bracketright", hl.dsp.focus({ workspace = "e+1" }))

-- Mouse bindings
-- left click drag to move
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
-- right click drag to resize
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
-- shift right click drag to resize and keep aspect ratio
hl.bind(
	mainMod .. " + SHIFT + mouse:273",
	hl.dsp.window.resize({
		keep_aspect_ratio = true,
	}),
	{ mouse = true }
)
pcall(require, "keybinds-resize-utils")
hl.bind(mainMod .. " + R", function()
	hl.dispatch(hl.dsp.submap("resize"))
	hl.dispatch(
		hl.dsp.exec_cmd(
			[[notify-send -h "string:x-canonical-private-synchronous:hyprland-submap"]]
				.. [[ -u low -t 2000 -e -a Hyprland -n ]]
				.. assetDir
				.. "Hyprland_Logo_Icon.svg"
				.. [[ Submap resize ]]
		)
	)
end)
hl.define_submap("resize", function()
	local step = 50
	-- Set repeating binds for resizing the active window.
	hl.bind("right", GetResizeDsp("right", step), { repeating = true })
	hl.bind("L", GetResizeDsp("right", step), { repeating = true })
	hl.bind("left", GetResizeDsp("left", step), { repeating = true })
	hl.bind("H", GetResizeDsp("left", step), { repeating = true })
	hl.bind("up", GetResizeDsp("up", step), { repeating = true })
	hl.bind("K", GetResizeDsp("up", step), { repeating = true })
	hl.bind("down", GetResizeDsp("down", step), { repeating = true })
	hl.bind("J", GetResizeDsp("down", step), { repeating = true })

	-- Use `reset` to go back to the global submap
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind(mainMod .. " + R", hl.dsp.submap("reset"))
	-- hl.bind("catchall", hl.dsp.submap("reset"))
end)
