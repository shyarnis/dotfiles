local wezterm = require("wezterm")
local act = wezterm.action
local config = wezterm.config_builder()

-- User settings
local font_name = "OpenMono Nerd"
local font_size = 10.5
local enable_blur = false
local opacity = 0.95
local color_scheme = "Catppuccin Mocha"
-- local color_scheme = "kanagawabones"
-- local color_scheme = "Kanagawa (Gogh)"
local use_ligatures = true
local show_tab_bar = true

-- Shell
config.default_prog = { "/usr/bin/fish", "--login" }

-- Window
config.window_decorations = "NONE"
config.initial_rows = 30
config.initial_cols = 100

-- Font
config.font = wezterm.font_with_fallback({
	font_name,
	"OpenMono Nerd",
	"Iosevka Nerd Font",
	"JetBrainsMono Nerd Font",
	"FiraCode Nerd Font",
})

config.font_size = font_size
config.harfbuzz_features = use_ligatures and {} or { "calt=0", "clig=0", "liga=0" }

-- Appearance
config.window_background_opacity = opacity
config.macos_window_background_blur = enable_blur and 20 or 0
config.color_scheme = color_scheme

-- Tabs
config.enable_tab_bar = show_tab_bar
config.hide_tab_bar_if_only_one_tab = false
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.tab_max_width = 14

-- Scrollback
config.scrollback_lines = 5000

-- Wayland
config.enable_wayland = false

-- Padding
config.window_padding = {
	left = 4,
	right = 4,
	top = 2,
	bottom = 2,
}

-- Keybindings
local keys = {
	-- New tab
	{ key = "T", mods = "CTRL|SHIFT", action = act.SpawnTab("CurrentPaneDomain") },

	-- Close tab
	-- { key = "d", mods = "CTRL", action = act.CloseCurrentTab({ confirm = false }) },
	{
		key = "d",
		mods = "CTRL",
		action = wezterm.action_callback(function(window, pane)
			local tab = window:active_tab()
			local panes = tab:panes()

			if #panes > 1 then
				window:perform_action(act.CloseCurrentPane({ confirm = false }), pane)
			else
				window:perform_action(act.CloseCurrentTab({ confirm = false }), pane)
			end
		end),
	},

	-- Next tab
	{ key = "Tab", mods = "CTRL", action = act.ActivateTabRelative(1) },

	-- Splits
	{ key = "{", mods = "CTRL|SHIFT", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
	{ key = "}", mods = "CTRL|SHIFT", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },

	-- Pane navigation
	{ key = "h", mods = "CTRL|SHIFT", action = act.ActivatePaneDirection("Left") }, -- overridden
	{ key = "l", mods = "CTRL|SHIFT", action = act.ActivatePaneDirection("Right") },
	{ key = "k", mods = "CTRL|SHIFT", action = act.ActivatePaneDirection("Up") },
	{ key = "j", mods = "CTRL|SHIFT", action = act.ActivatePaneDirection("Down") }, -- overridden

	-- Close pane
	{ key = "w", mods = "CTRL|SHIFT", action = act.CloseCurrentPane({ confirm = false }) },

	-- Rename tab
	{
		key = ":",
		mods = "CTRL|SHIFT",
		action = act.PromptInputLine({
			description = "Rename Tab",
			action = wezterm.action_callback(function(window, pane, line)
				if line then
					window:active_tab():set_title(line)
				end
			end),
		}),
	},

	-- Move tab left
	{ key = "LeftArrow", mods = "CTRL|SHIFT", action = act.MoveTabRelative(-1) },
	{ key = "H", mods = "CTRL|SHIFT", action = act.MoveTabRelative(-1) },

	-- Move tab right
	{ key = "RightArrow", mods = "CTRL|SHIFT", action = act.MoveTabRelative(1) },
	{ key = "L", mods = "CTRL|SHIFT", action = act.MoveTabRelative(1) },
}

-- ALT + 1..9 tab switching
for i = 1, 9 do
	keys[#keys + 1] = {
		key = tostring(i),
		mods = "ALT",
		action = act.ActivateTab(i - 1),
	}
end

config.keys = keys

return config
