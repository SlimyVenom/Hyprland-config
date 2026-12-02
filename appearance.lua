-- =========================================================
-- APPEARANCE
-- =========================================================

-- ---------------------------------------------------------
-- GENERAL APPEARANCE
-- ---------------------------------------------------------

-- Reference:
-- https://wiki.hypr.land/Configuring/Basics/Variables/

hl.config({
	general = {
		-- Gaps
		gaps_in = 5,
		gaps_out = 20,

		-- Borders
		border_size = 2,

		col = {
			active_border = {
				colors = { "rgba(33ccffee)", "rgba(00ff99ee)" },
				angle = 45,
			},
			inactive_border = "rgba(595959aa)",
		},

		-- Window resizing
		-- Resize windows by dragging borders or gaps
		resize_on_border = false,

		-- Window tearing
		-- See:
		-- https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/
		allow_tearing = false,

		-- Default layout
		layout = "dwindle",
	},

	-- -----------------------------------------------------
	-- WINDOW DECORATION
	-- -----------------------------------------------------

	decoration = {
		-- Rounded corners
		rounding = 10,
		rounding_power = 2,

		-- Window transparency
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		-- Shadows
		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		-- Background blur
		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.86,
		},
	},

	-- -----------------------------------------------------
	-- ANIMATIONS
	-- -----------------------------------------------------

	animations = {
		enabled = true,
	},
})

-- ---------------------------------------------------------
-- ANIMATION CURVES
-- ---------------------------------------------------------

-- Reference:
-- https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/

-- Bezier curves
hl.curve("easeOutQuint", {
	type = "bezier",
	points = { { 0.23, 1 }, { 0.32, 1 } },
})

hl.curve("easeInOutCubic", {
	type = "bezier",
	points = { { 0.65, 0.05 }, { 0.36, 1 } },
})

hl.curve("linear", {
	type = "bezier",
	points = { { 0, 0 }, { 1, 1 } },
})

hl.curve("almostLinear", {
	type = "bezier",
	points = { { 0.5, 0.5 }, { 0.75, 1 } },
})

hl.curve("quick", {
	type = "bezier",
	points = { { 0.15, 0 }, { 0.1, 1 } },
})

-- ---------------------------------------------------------
-- SPRING CURVES
-- ---------------------------------------------------------

hl.curve("easy", {
	type = "spring",
	mass = 1,
	stiffness = 238.1191,
	dampening = 24.21279333,
})

-- ---------------------------------------------------------
-- ANIMATION CONFIGURATION
-- ---------------------------------------------------------

-- Global and border animations
hl.animation({
	leaf = "global",
	enabled = true,
	speed = 10,
	bezier = "default",
})

hl.animation({
	leaf = "border",
	enabled = true,
	speed = 5.39,
	bezier = "easeOutQuint",
})

-- Window animations
hl.animation({
	leaf = "windows",
	enabled = true,
	speed = 4.79,
	spring = "easy",
})

hl.animation({
	leaf = "windowsIn",
	enabled = true,
	speed = 4.1,
	spring = "easy",
	style = "popin 87%",
})

hl.animation({
	leaf = "windowsOut",
	enabled = true,
	speed = 1.49,
	bezier = "linear",
	style = "popin 87%",
})

-- Fade animations
hl.animation({
	leaf = "fadeIn",
	enabled = true,
	speed = 1.73,
	bezier = "almostLinear",
})

hl.animation({
	leaf = "fadeOut",
	enabled = true,
	speed = 1.46,
	bezier = "almostLinear",
})

hl.animation({
	leaf = "fade",
	enabled = true,
	speed = 3.03,
	bezier = "quick",
})

-- Layer animations
hl.animation({
	leaf = "layers",
	enabled = true,
	speed = 3.81,
	bezier = "easeOutQuint",
})

hl.animation({
	leaf = "layersIn",
	enabled = true,
	speed = 4,
	bezier = "easeOutQuint",
	style = "fade",
})

hl.animation({
	leaf = "layersOut",
	enabled = true,
	speed = 1.5,
	bezier = "linear",
	style = "fade",
})

hl.animation({
	leaf = "fadeLayersIn",
	enabled = true,
	speed = 1.79,
	bezier = "almostLinear",
})

hl.animation({
	leaf = "fadeLayersOut",
	enabled = true,
	speed = 1.39,
	bezier = "almostLinear",
})

-- Workspace animations
hl.animation({
	leaf = "workspaces",
	enabled = true,
	speed = 1.94,
	bezier = "almostLinear",
	style = "fade",
})

hl.animation({
	leaf = "workspacesIn",
	enabled = true,
	speed = 1.21,
	bezier = "almostLinear",
	style = "fade",
})

hl.animation({
	leaf = "workspacesOut",
	enabled = true,
	speed = 1.94,
	bezier = "almostLinear",
	style = "fade",
})

-- Zoom animations
hl.animation({
	leaf = "zoomFactor",
	enabled = true,
	speed = 7,
	bezier = "quick",
})

-- ---------------------------------------------------------
-- OPTIONAL WORKSPACE RULES
-- ---------------------------------------------------------

-- Reference:
-- https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Smart gaps / No gaps when only
-- Uncomment these rules if you want to use them.

-- hl.workspace_rule({
-- 	workspace = "w[tv1]",
-- 	gaps_out = 0,
-- 	gaps_in = 0,
-- })

-- hl.workspace_rule({
-- 	workspace = "f[1]",
-- 	gaps_out = 0,
-- 	gaps_in = 0,
-- })

-- hl.window_rule({
-- 	name = "no-gaps-wtv1",
-- 	match = { float = false, workspace = "w[tv1]" },
-- 	border_size = 0,
-- 	rounding = 0,
-- })

-- hl.window_rule({
-- 	name = "no-gaps-f1",
-- 	match = { float = false, workspace = "f[1]" },
-- 	border_size = 0,
-- 	rounding = 0,
-- })
