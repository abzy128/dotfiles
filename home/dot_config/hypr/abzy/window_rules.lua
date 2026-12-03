hl.window_rule({
	match = {
		class = "^(org.telegram.desktop)$",
		title = "^(Media viewer)$",
	},
	fullscreen = false,
	--workspace = "unset",
	float = true,
})

hl.window_rule({ match = { title = "^(Open)$" }, float = true })
hl.window_rule({ match = { title = "^(Choose File)$" }, float = true })
hl.window_rule({ match = { title = "^(Save As)$" }, float = true })

hl.window_rule({
	name = "kde file picker",
	match = {
		class = "org.freedesktop.impl.portal.desktop.kde",
	},
	float = true,
	center = true,
	size = "1000 600",
})

hl.window_rule({
	name = "screen share picker",
	match = {
		class = "^(hyprland-share-picker|xdg-desktop-portal-hyprland)$",
	},
	float = true,
	center = true,
	size = "1000 600",
})

hl.window_rule({
	name = "screen share picker by title",
	match = {
		title = "^(Select what to share)$",
	},
	float = true,
	center = true,
	size = "1000 600",
})

hl.window_rule({
	name = "screen share indicator",
	match = {
		title = "^(.*)(is sharing (your|a) (screen|window|tab)|[Ss]creen [Ss]har(e|ing))(.*)$",
	},
	float = true,
	center = true,
	size = "600 160",
})

-- Steam's side windows float; in the scrolling layout they'd otherwise take a
-- full-width column and look fullscreen. The main window stays tiled.
hl.window_rule({
	name = "steam friends list",
	match = { class = "^(steam)$", title = "^(Friends List)$" },
	float = true,
	size = { 400, 800 },
})
hl.window_rule({
	name = "steam settings",
	match = { class = "^(steam)$", title = "^(Steam Settings)$" },
	float = true,
	center = true,
})

hl.window_rule({ match = { title = "^(Confirm to replace files)$" }, float = true })
hl.window_rule({ match = { title = "^(File Operation Progress)$" }, float = true })
hl.window_rule({ match = { class = "^(google-chrome)$", title = "^(Open File)$" }, float = true })
--hl.window_rule({ match = { title = "Bitwarden" }, float = true })

hl.window_rule({
	name = "pavucontrol",
	match = {
		class = "org.pulseaudio.pavucontrol",
	},
	float = true,
	center = true,
	size = "1000 600",
})

-- Bitwarden extension in Chromium
hl.window_rule({ match = { class = "(.*nngceckbapebfimnlniiiahkandclblb.*)" }, float = true })

-- # Ignore maximize requests from apps. You'll probably like this.
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

hl.window_rule({ match = { class = "(pinentry-)(.*)" }, stay_focused = true })

hl.window_rule({ match = { class = "zoom", title = "annotate_toolbar" }, float = true, workspace = "silent" })

-- Noctalia Settings
hl.window_rule({
	match = { class = "dev.noctalia.Noctalia" },
	float = true,
	size = { 1080, 920 },
})
