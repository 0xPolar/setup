--- wezterm.lua - personal configuration
local wezterm = require("wezterm")
local config = {}
if wezterm.config_builder then
	config = wezterm.config_builder()
end

-- ── Theme ────────────────────────────────────────────────────
config.color_scheme = "Tokyo Night Storm (Gogh)"

-- ── Font ─────────────────────────────────────────────────────
config.font = wezterm.font("0xProto Nerd Font")
config.font_size = 11.0

-- ── Window / Appearance ─────────────────────────────────────
config.window_decorations = "NONE"
config.window_background_opacity = 0.85
config.window_padding = {
	left = "1cell",
	right = "1cell",
	top = "0.0cell",
	bottom = "0.5cell",
}
config.initial_rows = 42
config.initial_cols = 124
config.enable_scroll_bar = true
config.scrollback_lines = 5000
config.default_workspace = "main"

-- ── Tab Bar ─────────────────────────────────────────────────
config.enable_tab_bar = true
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.show_tab_index_in_tab_bar = true
config.hide_tab_bar_if_only_one_tab = true
config.status_update_interval = 1000

-- ── Inactive Pane Dimming ───────────────────────────────────
config.inactive_pane_hsb = {
	saturation = 0.24,
	brightness = 0.5,
}

-- ── Cursor ──────────────────────────────────────────────────
config.default_cursor_style = "BlinkingBar"
config.cursor_blink_rate = 0

-- ── Bell ────────────────────────────────────────────────────
config.audible_bell = "Disabled"

-- ── Keybindings (Alt as primary modifier) ──────────────────
config.keys = {
	-- Tabs
	{ key = "t", mods = "ALT", action = wezterm.action.SpawnTab("CurrentPaneDomain") },
	{ key = "w", mods = "ALT", action = wezterm.action.CloseCurrentTab({ confirm = true }) },
	{ key = "n", mods = "ALT", action = wezterm.action.ActivateTabRelative(1) },
	{ key = "p", mods = "ALT", action = wezterm.action.ActivateTabRelative(-1) },
	{ key = "Tab", mods = "ALT", action = wezterm.action.ActivateTabRelative(1) },

	-- Jump to specific tabs
	{ key = "phys:1", mods = "ALT", action = wezterm.action.ActivateTab(0) },
	{ key = "phys:2", mods = "ALT", action = wezterm.action.ActivateTab(1) },
	{ key = "phys:3", mods = "ALT", action = wezterm.action.ActivateTab(2) },
	{ key = "phys:4", mods = "ALT", action = wezterm.action.ActivateTab(3) },
	{ key = "phys:5", mods = "ALT", action = wezterm.action.ActivateTab(4) },
	{ key = "phys:6", mods = "ALT", action = wezterm.action.ActivateTab(5) },
	{ key = "phys:7", mods = "ALT", action = wezterm.action.ActivateTab(6) },
	{ key = "phys:8", mods = "ALT", action = wezterm.action.ActivateTab(7) },
	{ key = "phys:9", mods = "ALT", action = wezterm.action.ActivateTab(8) },

	-- Move tabs
	{ key = "[", mods = "ALT", action = wezterm.action.MoveTabRelative(-1) },
	{ key = "]", mods = "ALT", action = wezterm.action.MoveTabRelative(1) },

	-- Rename tab
	{
		key = "r",
		mods = "ALT",
		action = wezterm.action.PromptInputLine({
			description = "Enter new tab title",
			action = wezterm.action_callback(function(window, pane, line)
				if line then
					window:active_tab():set_title(line)
				end
			end),
		}),
	},

	-- Splits / Panes
	{ key = "d", mods = "ALT", action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
	{ key = "s", mods = "ALT", action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }) },
	{ key = "x", mods = "ALT", action = wezterm.action.CloseCurrentPane({ confirm = true }) },
	{ key = "z", mods = "ALT", action = wezterm.action.TogglePaneZoomState },

	-- Navigate panes (vim-style)
	{ key = "h", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Left") },
	{ key = "j", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Down") },
	{ key = "k", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Up") },
	{ key = "l", mods = "ALT", action = wezterm.action.ActivatePaneDirection("Right") },

	-- Resize panes
	{ key = "LeftArrow", mods = "ALT", action = wezterm.action.AdjustPaneSize({ "Left", 3 }) },
	{ key = "RightArrow", mods = "ALT", action = wezterm.action.AdjustPaneSize({ "Right", 3 }) },
	{ key = "UpArrow", mods = "ALT", action = wezterm.action.AdjustPaneSize({ "Up", 3 }) },
	{ key = "DownArrow", mods = "ALT", action = wezterm.action.AdjustPaneSize({ "Down", 3 }) },

	-- Scrollback & search
	{ key = "f", mods = "ALT", action = wezterm.action.Search({ CaseInSensitiveString = "" }) },
	{ key = "Backspace", mods = "ALT", action = wezterm.action.ClearScrollback("ScrollbackAndViewport") },

	-- Copy mode & quick select
	{ key = "v", mods = "ALT", action = wezterm.action.ActivateCopyMode },
	{ key = "q", mods = "ALT", action = wezterm.action.QuickSelect },

	-- Command palette
	{ key = "Space", mods = "ALT", action = wezterm.action.ActivateCommandPalette },

	-- Debug overlay
	{ key = "F12", mods = "ALT", action = wezterm.action.ShowDebugOverlay },

	-- ── Simple keybinds (not Hyper) ─────────────────────────
	-- Copy/Paste
	{ key = "c", mods = "CTRL|SHIFT", action = wezterm.action.CopyTo("Clipboard") },
	{ key = "v", mods = "CTRL|SHIFT", action = wezterm.action.PasteFrom("Clipboard") },

	-- Font size
	{ key = "=", mods = "CTRL", action = wezterm.action.IncreaseFontSize },
	{ key = "-", mods = "CTRL", action = wezterm.action.DecreaseFontSize },
	{ key = "0", mods = "CTRL", action = wezterm.action.ResetFontSize },

	-- Scroll
	{ key = "PageUp", mods = "SHIFT", action = wezterm.action.ScrollByPage(-1) },
	{ key = "PageDown", mods = "SHIFT", action = wezterm.action.ScrollByPage(1) },
}

-- ── Status Bar ──────────────────────────────────────────────
wezterm.on("update-status", function(window, pane)
	local basename = function(s)
		return string.gsub(s, "(.*[/\\])(.*)", "%2")
	end

	local cwd = pane:get_current_working_dir()
	if cwd then
		if type(cwd) == "userdata" then
			cwd = basename(cwd.file_path)
		else
			cwd = basename(cwd)
		end
	else
		cwd = ""
	end

	local cmd = pane:get_foreground_process_name()
	cmd = cmd and basename(cmd) or ""

	local time = wezterm.strftime("%H:%M")

	window:set_right_status(wezterm.format({
		{ Text = wezterm.nerdfonts.md_folder .. "  " .. cwd },
		{ Text = " | " },
		{ Foreground = { Color = "#e0af68" } },
		{ Text = wezterm.nerdfonts.fa_code .. "  " .. cmd },
		"ResetAttributes",
		{ Text = " | " },
		{ Text = wezterm.nerdfonts.md_clock .. "  " .. time },
		{ Text = "  " },
	}))
end)

return config
