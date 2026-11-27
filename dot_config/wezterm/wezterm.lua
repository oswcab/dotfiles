local wezterm = require("wezterm")
local resurrect = wezterm.plugin.require("https://github.com/StephenGemin/resurrect.wezterm")
-- tabline temporarily disabled while debugging sync-panes broadcast
-- local tabline = wezterm.plugin.require("https://github.com/michaelbrusegard/tabline.wez")

-- tabline.setup({
-- 	options = {
-- 		icons_enabled = true,
-- 		theme = "Catppuccin Mocha",
-- 		tabs_enabled = true,
-- 		section_separators = "",
-- 		component_separators = "|",
-- 		tab_separators = "",
-- 	},
-- 	sections = {
-- 		tabline_a = { "mode" },
-- 		tabline_b = { "workspace" },
-- 		tabline_c = { "domain" },
-- 		tabline_x = { "ram", "cpu" },
-- 		tabline_y = { "datetime" },
-- 		tabline_z = { "hostname" },
-- 		tab_active = {
-- 			"index",
-- 			{ "parent", padding = 0 },
-- 			"/",
-- 			{ "cwd", padding = { left = 0, right = 1 } },
-- 			{ "zoomed", padding = 0 },
-- 		},
-- 		tab_inactive = { "index", { "process", padding = { left = 0, right = 1 } } },
-- 	},
-- 	extensions = { "resurrect" },
-- })

local act = wezterm.action

-- resurrect.setup() wires up periodic_save + event_driven_save + gui-startup restore.
-- Called after the config table is defined (see below).

-- Load the sync_panes plugin
local sync_panes = wezterm.plugin.require("https://github.com/annie444/sync-panes.wez")

local config = {
	-- How many lines of scrollback you want to retain per tab
	scrollback_lines = 5000,
	enable_wayland = false,
	window_padding = {
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
	},
	audible_bell = "Disabled",
	set_environment_variables = {
		EDITOR = "nvim",
		VISUAL = "nvim",
	},
	-- inactive pane style
	inactive_pane_hsb = {
		saturation = 0.9,
		brightness = 0.8,
	},
	-- Close pane/tab when shell exits (e.g. Ctrl-D)
	exit_behavior = "Close",
	-- Leader key, use with mods="LEADER"
	-- leader = { key = "Alt", timeout_milliseconds = 1000 },

	-- disable_default_key_bindings = true,
	-- debug_key_events = true,
	window_decorations = "RESIZE",
	keys = {
		-- Panes
		{
			key = "q",
			mods = "SHIFT|ALT",
			action = wezterm.action.CloseCurrentPane({ confirm = true }),
		},
		{
			key = "q",
			mods = "ALT",
			action = wezterm.action.CloseCurrentTab({ confirm = true }),
		},
		{
			key = "|",
			mods = "SHIFT|ALT",
			action = wezterm.action.SplitPane({
				direction = "Right",
				size = { Percent = 50 },
			}),
		},
		{
			key = "_",
			mods = "SHIFT|ALT",
			action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
		},
		{
			key = "LeftArrow",
			mods = "ALT",
			action = act.ActivatePaneDirection("Left"),
		},
		{
			key = "RightArrow",
			mods = "ALT",
			action = act.ActivatePaneDirection("Right"),
		},
		{
			key = "UpArrow",
			mods = "ALT",
			action = act.ActivatePaneDirection("Up"),
		},
		{
			key = "DownArrow",
			mods = "ALT",
			action = act.ActivatePaneDirection("Down"),
		},

		-- Tabs
		{ key = "mapped:t", mods = "ALT", action = wezterm.action({ SpawnTab = "CurrentPaneDomain" }) },
		{ key = "mapped:t", mods = "CTRL|SHIFT", action = wezterm.action({ SpawnTab = "DefaultDomain" }) },
		{ key = "Tab", mods = "CTRL", action = wezterm.action({ ActivateTabRelative = -1 }) },
		{ key = "Tab", mods = "CTRL|SHIFT", action = wezterm.action({ ActivateTabRelative = 1 }) },
		{ key = "n", mods = "ALT", action = wezterm.action.ActivateTabRelative(1) },
		{ key = "p", mods = "ALT", action = wezterm.action.ActivateTabRelative(-1) },
		{ key = "1", mods = "ALT", action = wezterm.action.ActivateTab(0) },
		{ key = "2", mods = "ALT", action = wezterm.action.ActivateTab(1) },
		{ key = "3", mods = "ALT", action = wezterm.action.ActivateTab(2) },
		{ key = "4", mods = "ALT", action = wezterm.action.ActivateTab(3) },
		{ key = "5", mods = "ALT", action = wezterm.action.ActivateTab(4) },
		{ key = "6", mods = "ALT", action = wezterm.action.ActivateTab(5) },
		{ key = "7", mods = "ALT", action = wezterm.action.ActivateTab(6) },
		{ key = "8", mods = "ALT", action = wezterm.action.ActivateTab(7) },
		{ key = "9", mods = "ALT", action = wezterm.action.ActivateTab(8) },
		{ key = "1", mods = "CTRL|ALT", action = wezterm.action.MoveTab(0) },
		{ key = "2", mods = "CTRL|ALT", action = wezterm.action.MoveTab(1) },
		{ key = "3", mods = "CTRL|ALT", action = wezterm.action.MoveTab(2) },
		{ key = "4", mods = "CTRL|ALT", action = wezterm.action.MoveTab(3) },
		{ key = "5", mods = "CTRL|ALT", action = wezterm.action.MoveTab(4) },
		{ key = "6", mods = "CTRL|ALT", action = wezterm.action.MoveTab(5) },
		{ key = "7", mods = "CTRL|ALT", action = wezterm.action.MoveTab(6) },
		{ key = "8", mods = "CTRL|ALT", action = wezterm.action.MoveTab(7) },
		{ key = "9", mods = "CTRL|ALT", action = wezterm.action.MoveTab(8) },
		{ key = "F9", mods = "ALT", action = wezterm.action.ShowTabNavigator },

		-- Resurrect: save workspace
		{
			key = "s",
			mods = "ALT",
			action = wezterm.action_callback(function(win, pane)
				resurrect.state_manager.save_state(resurrect.workspace_state.get_workspace_state())
				resurrect.window_state.save_window_action()
			end),
		},
		-- Resurrect: restore workspace
		{
			key = "r",
			mods = "ALT",
			action = wezterm.action_callback(function(win, pane)
				resurrect.fuzzy_loader.fuzzy_load(win, pane, function(id, label)
					local type = string.match(id, "^([^/]+)")
					id = string.match(id, "([^/]+)$")
					id = string.match(id, "(.+)%..+$")
					if type == "workspace" then
						local state = resurrect.state_manager.load_state(id, "workspace")
						resurrect.workspace_state.restore_workspace(state, {
							window = win,
							relative = true,
							restore_text = true,
							on_pane_restore = resurrect.tab_state.default_on_pane_restore,
						})
					elseif type == "window" then
						local state = resurrect.state_manager.load_state(id, "window")
						resurrect.window_state.restore_window(pane:window(), state, {
							relative = true,
							restore_text = true,
							on_pane_restore = resurrect.tab_state.default_on_pane_restore,
						})
					elseif type == "tab" then
						local state = resurrect.state_manager.load_state(id, "tab")
						resurrect.tab_state.restore_tab(pane:tab(), state, {
							relative = true,
							restore_text = true,
							on_pane_restore = resurrect.tab_state.default_on_pane_restore,
						})
					end
				end)
			end),
		},
	},

	-- Default font
	-- font = wezterm.font_with_fallback( {
	-- 	{family="Berkeley Mono" },
	-- 	"Noto Color Emoji",
	-- }),

	font_size = 13.0,
	-- font_rules = {
	-- {
	-- 	-- Italic
	-- 	italic=true,
	-- 	font = wezterm.font_with_fallback( {
	-- 		{family="Berkeley Mono", italic=true},
	-- 		"Inconsolata Nerd Font Mono",
	-- 		"Noto Color Emoji",
	-- 	}),
	-- },
	-- {
	-- 	-- Bold
	-- 	intensity="Bold", italic=false,
	-- 	font = wezterm.font_with_fallback( {
	-- 		{family="Berkeley Mono", weight="Bold"},
	-- 		"Inconsolata Nerd Font Mono",
	-- 		"Noto Color Emoji",
	-- 	}),
	-- },
	-- {
	-- 	-- Bold Italic
	-- 	intensity="Bold", italic=true,timeout_milliseconds = 1000
	-- 	font = wezterm.font_with_fallback( {
	-- 		{family="Berkeley Mono", weight=700, stretch="Expanded"},
	-- 		"Noto Color Emoji",
	-- 	}),
	-- },
	-- },
	-- -- Font options
	-- harfbuzz_features = {
	--		"dlig", -- Ligatures
	--		"ss01", -- Single-story a
	--		"ss02", -- Single-story g
	--		"ss03", -- Simplified f
	--		"ss04", -- Simplified i
	--		"ss05", -- Simplified l
	--		"ss06", -- Simplified
	-- 		"ss07", -- Simplified italic diagonals (kwxyz)
	-- 		"ss08", -- No-serif L and Z
	-- 		"ss09", -- Simplified 6 and 9
	-- 		"ss10", -- Dotted 0
	--		"ss11", -- Simplified 1
	--		"ss12", -- Simplified @
	-- },

	-- Font rendering
	-- freetype_render_target = "Light",

	-- Cursor style
	-- default_cursor_style = "SteadyBar",

	-- Hide tab bar when there is only a single tab
	hide_tab_bar_if_only_one_tab = true,
	tab_bar_at_bottom = true,
	skip_close_confirmation_for_processes_named = {
		"bash",
		"sh",
		"zsh",
		"fish",
		"tmux",
		"zellij",
	},
	-- colors = require("colors"),
}

-- tabline.apply_to_config(config)

resurrect.setup(config, {
	periodic_interval = 300,
	save_workspaces = true,
	-- save_on_focus_loss = true,
})

sync_panes.apply_to_config(config, {
	toggle_key = "y",
	toggle_mods = "CTRL|SHIFT",
	-- Keep the plugin's built-in indicator/border off: `border` calls
	-- window:set_config_overrides() from inside the toggle handler, which
	-- races with ActivateKeyTable and breaks broadcast. Use is_synced()
	-- below instead for a safe status readout.
	indicator = false,
	border = false,
})

wezterm.on("update-status", function(window, _)
	if sync_panes.is_synced(window) then
		window:set_right_status(wezterm.format({
			{ Foreground = { AnsiColor = "Red" } },
			{ Attribute = { Intensity = "Bold" } },
			{ Text = " SYNC " },
		}))
	else
		window:set_right_status("")
	end
end)

return config
