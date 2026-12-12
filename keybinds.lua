-- Configure keybinds
local wezterm = require("wezterm") ---@type Wezterm
local act = wezterm.action ---@type Action
local M = {}

local function is_nvim(pane)
	return pane:get_user_vars().IS_NVIM == "true"
end

local function neovim_passthru(nvim_action, wezterm_action)
	return wezterm.action_callback(function(win, pane)
		-- Passthru to nvim
		win:perform_action(is_nvim(pane) and nvim_action or wezterm_action, pane)
	end)
end

local function forward_keybind(key, mods)
	---@type Wezterm.Action.KeyAssignmentLiteral
	return { SendKey = { key = key, mods = mods } }
end

local function remap_forward_keybind(key_combo)
	return act.Multiple(key_combo)
end

local function toggle_term()
	return {
		key = "`",
		mods = "CTRL",
		action = wezterm.action_callback(function(window, pane)
			local tab = pane:tab()
			local panes_with_info = tab:panes_with_info()

			if #panes_with_info == 1 then
				pane:split({ direction = "Bottom", size = 0.3 })
				return
			end

			local pane_is_zoomed = false
			for _, pane_info in ipairs(panes_with_info) do
				if pane_info.is_active then
					pane_is_zoomed = pane_info.is_zoomed
					break
				end
			end

			if pane_is_zoomed then
				tab:set_zoomed(false)
				window:perform_action({ ActivatePaneDirection = "Down" }, pane)
			else
				window:perform_action({ ActivatePaneDirection = "Up" }, pane)
				tab:set_zoomed(true)
			end
		end),
	}
end

local pane_direction_keys = {
	h = "Left",
	j = "Down",
	k = "Up",
	l = "Right",
}

local function split_nav(resize_or_move, key)
	return {
		key = key,
		mods = resize_or_move == "resize" and "CTRL|SHIFT" or "CTRL",
		action = neovim_passthru(
			forward_keybind(key, resize_or_move == "resize" and "CTRL|SHIFT" or "CTRL"),
			resize_or_move == "resize" and { AdjustPaneSize = { pane_direction_keys[key], 3 } }
				or { ActivatePaneDirection = pane_direction_keys[key] }
		),
	}
end

local function split_handle(split_type, key)
	return {
		key = key,
		mods = "ALT",
		action = neovim_passthru(
			forward_keybind(key, "ALT"),
			split_type == "horizontal" and act.SplitHorizontal({ domain = "CurrentPaneDomain" })
				or act.SplitVertical({ domain = "CurrentPaneDomain" })
		),
	}
end

function M.config()
	local cfg = {}
	cfg.disable_default_key_bindings = true

	---@type Key[]
	local keys = {
		{
			key = "n",
			mods = "ALT",
			action = act.SpawnCommandInNewTab({ cwd = wezterm.home_dir }),
		},
		{
			key = "q",
			mods = "ALT",
			action = act.CloseCurrentPane({ confirm = false }),
		},

		-- Debug panel
		{
			key = "D",
			mods = "CTRL|SHIFT",
			action = act.ShowDebugOverlay,
		},

		toggle_term(),

		-- Fast copy-paste
		{
			key = "C",
			mods = "CTRL|SHIFT",
			action = act.CopyTo("Clipboard"),
		},
		{
			key = "V",
			mods = "CTRL|SHIFT",
			action = act.PasteFrom("Clipboard"),
		},

		-- VI Mode
		{
			key = "v",
			mods = "ALT",
			action = act.ActivateCopyMode,
		},

		split_handle("horizontal", "\\"),
		split_handle("vertical", "-"),

		{ key = ",", mods = "ALT", action = act.ActivateTabRelative(-1) },
		{ key = ".", mods = "ALT", action = act.ActivateTabRelative(1) },

		-- Fast scroll
		{ key = "PageUp", mods = "SHIFT", action = act.ScrollByPage(-1) },
		{ key = "PageDown", mods = "SHIFT", action = act.ScrollByPage(1) },

		-- Utility / navigation
		{ key = "p", mods = "CTRL|SHIFT", action = act.ActivateCommandPalette },
		{ key = "f", mods = "CTRL|SHIFT", action = act.Search("CurrentSelectionOrEmptyString") },
		{ key = "Space", mods = "CTRL|SHIFT", action = act.QuickSelect },
		{ key = "z", mods = "CTRL|SHIFT", action = act.TogglePaneZoomState },
		{ key = "r", mods = "CTRL|SHIFT", action = act.ReloadConfiguration },

		-- Font size
		{ key = "=", mods = "CTRL", action = act.IncreaseFontSize },
		{ key = "-", mods = "CTRL", action = act.DecreaseFontSize },
		{ key = "0", mods = "CTRL", action = act.ResetFontSize },
	}

	for k in pairs(pane_direction_keys) do
		table.insert(keys, split_nav("resize", k))
		table.insert(keys, split_nav("move", k))
	end

	for i = 1, 5, 1 do
		table.insert(keys, {
			key = tostring(i),
			mods = "CTRL",
			action = act.ActivateTab(i - 1),
		})
	end

	cfg.keys = keys
	return cfg
end

return M.config()
