-- Keys from the ASUS ROG laptop (keyboard backlight, asusctl, touchpad
-- toggle). Harmless on machines without them: the keys never fire.
hl.bind("XF86KbdBrightnessUp", hl.dsp.exec_cmd("brightnessctl -d asus::kbd_backlight s +1"))
hl.bind("XF86KbdBrightnessDown", hl.dsp.exec_cmd("brightnessctl -d asus::kbd_backlight s 1-"))
hl.bind("XF86Launch3", hl.dsp.exec_cmd("asusctl aura -n"))
hl.bind(
	"XF86Launch4",
	hl.dsp.exec_cmd(
		'asusctl profile -n && notify-send -r 57705 "Profile: $(asusctl profile --profile-get | grep -oP "is \\K.*")" -a asusctl'
	)
)
hl.bind("XF86TouchpadToggle", hl.dsp.exec_cmd("~/.local/bin/toggleTouchpad"))
