-- Configure keybinds
local act = require("wezterm").action
local M = {}

function M.config()
    local cfg = {}
    cfg.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 1000 }

    local ldrmod = "LEADER"
    local keys = {
        -- Pane splits & navigation
        {
            key = "|",
            mods = "LEADER|SHIFT",
            action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
        },
        {
            key = "-",
            mods = ldrmod,
            action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
        },
        {
            key = "x",
            mods = ldrmod,
            action = act.CloseCurrentPane({ confirm = true }),
        },
        {
            key = "h",
            mods = ldrmod,
            action = act.ActivatePaneDirection("Left"),
        },
        {
            key = "l",
            mods = ldrmod,
            action = act.ActivatePaneDirection("Right"),
        },
        {
            key = "k",
            mods = ldrmod,
            action = act.ActivatePaneDirection("Up"),
        },
        {
            key = "j",
            mods = ldrmod,
            action = act.ActivatePaneDirection("Down"),
        },
        {
            key = "s",
            mods = ldrmod,
            action = act.PaneSelect({ alphabet = "1234567890" }),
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

        -- Open Nvim configs
        {
            key = "v",
            mods = ldrmod,
            action = act.SplitPane {
                direction = 'Right',
                size = { Percent = 50 },
                command = { args = { 'bash', '-c', 'cd ~/.config/nvim && nvim -c "Oil"' } },
            }
        },
        {
            key = "v",
            mods = "LEADER|SHIFT",
            action = act.SpawnCommandInNewWindow({
                args = { 'bash', '-c', 'cd ~/.config/nvim && nvim -c "Oil"' }
            }),
        },

        -- Fast scroll
        { key = 'PageUp',   mods = 'SHIFT', action = act.ScrollByPage(-1) },
        { key = 'PageDown', mods = 'SHIFT', action = act.ScrollByPage(1) },
    }
    cfg.keys = keys
    return cfg
end

return M.config()
