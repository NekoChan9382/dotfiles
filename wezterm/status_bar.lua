local wezterm = require("wezterm")
local M = {}

local function current_directory(window)
	local cwd = window:active_pane():get_current_working_dir()
	local path = cwd and cwd.file_path
	local home = wezterm.home_dir
	if path == home then
		return "~"
	end
	if path and path:sub(1, #home + 1) == home .. "/" then
		return "~" .. path:sub(#home + 1)
	end
	return path
end

function M.setup(config)
	local ok, tabline = pcall(wezterm.plugin.require, "https://github.com/michaelbrusegard/tabline.wez")
	if not ok then
		wezterm.log_warn("Failed to load tabline.wez: " .. tostring(tabline))
		return
	end

	package.preload["tabline.components.window.current_directory"] = function()
		return {
			default_opts = { icon = wezterm.nerdfonts.oct_file_directory },
			update = current_directory,
		}
	end

	tabline.setup({
		options = { theme = config.color_scheme },
		sections = {
			tabline_a = { "mode" },
			tabline_b = { "current_directory" },
			tabline_c = {},
			tab_active = { "index", "zoomed", "cwd" },
			tab_inactive = { "index", "process" },
			tabline_x = {},
			tabline_y = { "workspace" },
			tabline_z = { { "datetime", style = "%H:%M" } },
		},
	})
end

return M
