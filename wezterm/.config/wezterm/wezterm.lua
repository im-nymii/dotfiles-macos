-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices

-- Hide the titlebar
config.window_decorations = "RESIZE"

-- Enable background blur
config.macos_window_background_blur = 20

-- Enable background transparency
config.window_background_opacity = 0.8
config.text_background_opacity = 1

-- Add padding to the window
config.window_padding = {
	left = 20,
	right = 20,
	top = 20,
	bottom = 20,
}

-- Remove exit confirmation
config.window_close_confirmation = "NeverPrompt"

-- Set custom cursor style
config.default_cursor_style = "SteadyBar"

-- Disable the tab bar
config.enable_tab_bar = false

-- Set font and font size
config.font = wezterm.font("CaskaydiaMono Nerd Font Mono")
config.font_size = 16.0

config.color_scheme = "Tokyo Night"

-- Key bindings for Option+Arrow to move by word
config.keys = {
	{ key = "LeftArrow", mods = "OPT", action = wezterm.action.SendString("\x1bb") }, -- Alt+B (backward word)
	{ key = "RightArrow", mods = "OPT", action = wezterm.action.SendString("\x1bf") }, -- Alt+F (forward word)
}

config.colors = {
	background = "#1a1b26",
	foreground = "#c0caf5",
	cursor_bg = "#c0caf5",
	cursor_fg = "#1a1b26",
	cursor_border = "#c0caf5",
	selection_bg = "#33467c",
	selection_fg = "#c0caf5",
	ansi = { "#15161e", "#f7768e", "#9ece6a", "#e0af68", "#7aa2f7", "#bb9af7", "#7dcfff", "#a9b1d6" },
	brights = { "#414868", "#f7768e", "#9ece6a", "#e0af68", "#7aa2f7", "#bb9af7", "#7dcfff", "#c0caf5" },
}

-- Returns the config
return config
