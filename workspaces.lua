-- =========================================================
-- WINDOWS AND WORKSPACES
-- =========================================================

-- ---------------------------------------------------------
-- REFERENCES
-- ---------------------------------------------------------

-- Window rules:
-- https://wiki.hypr.land/Configuring/Basics/Window-Rules/

-- Workspace rules:
-- https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- ---------------------------------------------------------
-- WINDOW RULES
-- ---------------------------------------------------------

-- Suppress maximize requests from all applications
local suppressMaximizeRule = hl.window_rule({
	name = "suppress-maximize-events",
	match = {
		class = ".*",
	},

	suppress_event = "maximize",
})

-- Disable this rule if needed:
-- suppressMaximizeRule:set_enabled(false)

-- Fix dragging issues with XWayland windows
hl.window_rule({
	name = "fix-xwayland-drags",

	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- ---------------------------------------------------------
-- APPLICATION-SPECIFIC RULES
-- ---------------------------------------------------------

-- Hyprland-run
hl.window_rule({
	name = "move-hyprland-run",

	match = {
		class = "hyprland-run",
	},

	move = "20 monitor_h-120",
	float = true,
})

-- ---------------------------------------------------------
-- LAYER RULES (OPTIONAL)
-- ---------------------------------------------------------

-- Layer rules also return a handle.

-- Example: Disable animations for a specific overlay
-- local overlayLayerRule = hl.layer_rule({
-- 	name = "no-anim-overlay",
-- 	match = {
-- 		namespace = "^my-overlay$",
-- 	},
-- 	no_anim = true,
-- })

-- Disable this rule if needed:
-- overlayLayerRule:set_enabled(false)
