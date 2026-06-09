-- Configure keybinds
local wt = require("wezterm") ---@type Wezterm
local act = wt.action ---@type Action
local M = {}

function M.config()
    local cfg = {}
    -- cfg.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 1000 }
    cfg.disable_default_key_bindings = true

    local ldrmod = "ALT"
    ---@type Key[]
    local keys = {
        -- Pane splits & navigation
        {
            key = "[",
            mods = ldrmod,
            action = act.ActivateTabRelative(-1),
        },
        {
            key = "]",
            mods = ldrmod,
            action = act.ActivateTabRelative(1),
        },
        {
            key = "n",
            mods = ldrmod,
            action = act.SpawnTab("CurrentPaneDomain"),
        },
        {
            key = "d",
            mods = ldrmod,
            action = act.CloseCurrentPane({ confirm = false }),
        },
        {
            key = "s",
            mods = ldrmod,
            action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
        },
        {
            key = "v",
            mods = ldrmod,
            action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
        },
        {
            key = "h",
            mods = ldrmod,
            action = act.ActivatePaneDirection("Left"),
        },
        {
            key = "j",
            mods = ldrmod,
            action = act.ActivatePaneDirection("Down"),
        },
        {
            key = "k",
            mods = ldrmod,
            action = act.ActivatePaneDirection("Up"),
        },
        {
            key = "l",
            mods = ldrmod,
            action = act.ActivatePaneDirection("Right"),
        },

        -- Adjust active pane size
        {
            key = "LeftArrow",
            mods = ldrmod,
            action = act.AdjustPaneSize({ "Left", 5 }),
        },
        {
            key = "RightArrow",
            mods = ldrmod,
            action = act.AdjustPaneSize({ "Right", 5 }),
        },
        {
            key = "UpArrow",
            mods = ldrmod,
            action = act.AdjustPaneSize({ "Up", 5 }),
        },
        {
            key = "DownArrow",
            mods = ldrmod,
            action = act.AdjustPaneSize({ "Down", 5 }),
        },

        -- Fast copy-paste
        {
            key = "c",
            mods = "CTRL|SHIFT",
            action = act.CopyTo("Clipboard"),
        },
        {
            key = "v",
            mods = "CTRL|SHIFT",
            action = act.PasteFrom("Clipboard"),
        },

        -- Fast scroll
        { key = 'PageUp',   mods = 'SHIFT', action = act.ScrollByPage(-1) },
        { key = 'PageDown', mods = 'SHIFT', action = act.ScrollByPage(1) },
    }
    cfg.keys = keys
    return cfg
end

return M.config()
