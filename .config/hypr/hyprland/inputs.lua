-- https://wiki.hypr.land/Configuring/Variables/#input
-- Shared defaults — do not edit. Add user-specific input config in custom/inputs.lua.

hl.config({
	input = {
		resolve_binds_by_sym = true,
		kb_layout = "fr,us",
		kb_variant = ",altgr-intl",
		kb_model = "",
		kb_options = "grp:alt_shift_toggle,lv3:switch",
		kb_rules = "",
		numlock_by_default = true,
		follow_mouse = 1,
		sensitivity = 0,
		touchpad = {
			natural_scroll = false,
		},
	},
})

-- https://wiki.hypr.land/Configuring/Gestures
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
