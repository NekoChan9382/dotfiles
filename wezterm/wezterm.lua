-- ==================================================
--  KoolDots (2026)
--  Project URL: https://github.com/LinuxBeginnings
--  License: GNU GPLv3
--  SPDX-License-Identifier: GPL-3.0-or-later
-- ==================================================

-- Config from Drew @justaguylinux small mods
local wezterm = require("wezterm")
local config = wezterm.config_builder()
local act = wezterm.action

-- Shell
config.default_prog = { "/usr/bin/zsh", "-i" }

-- Font
config.font = wezterm.font_with_fallback({
	"HackGen35 Console NF",
	"JetBrainsMono Nerd Font",
	"Noto Sans Mono CJK JP",
	"Noto Color Emoji",
})

config.font_size = 12.0
config.line_height = 1.05
config.cell_width = 1.0

-- Color scheme
config.color_scheme = "Catppuccin Mocha"

-- Window
config.enable_wayland = true
config.window_decorations = "NONE"
config.window_background_opacity = 0.95

config.window_padding = {
	left = 8,
	right = 8,
	top = 8,
	bottom = 8,
}

config.initial_cols = 120
config.initial_rows = 30

-- Tab bar
config.enable_tab_bar = true
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = false
config.tab_bar_at_bottom = true
config.show_new_tab_button_in_tab_bar = false

-- Scrollback
config.enable_scroll_bar = false
config.scrollback_lines = 10000

-- Behavior
config.default_cursor_style = "SteadyBlock"
config.hide_mouse_cursor_when_typing = true
config.use_ime = true
config.audible_bell = "Disabled"
config.adjust_window_size_when_changing_font_size = false
config.automatically_reload_config = true

-- Keybindings
config.keys = {
	{
		key = "d",
		mods = "CTRL|SHIFT",
		action = act.SplitHorizontal({
			domain = "CurrentPaneDomain",
		}),
	},
	{
		key = "s",
		mods = "CTRL|SHIFT",
		action = act.SplitVertical({
			domain = "CurrentPaneDomain",
		}),
	},
	{
		key = "h",
		mods = "CTRL|SHIFT",
		action = act.ActivatePaneDirection("Left"),
	},
	{
		key = "j",
		mods = "CTRL|SHIFT",
		action = act.ActivatePaneDirection("Down"),
	},
	{
		key = "k",
		mods = "CTRL|SHIFT",
		action = act.ActivatePaneDirection("Up"),
	},
	{
		key = "l",
		mods = "CTRL|SHIFT",
		action = act.ActivatePaneDirection("Right"),
	},
}

require("status_bar").setup(config)

return config
