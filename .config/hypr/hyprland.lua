-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- Ported from the i3 config's `assign` rules. "silent" matches i3's behaviour
-- of placing the window without pulling focus to that workspace.
-- The i3 `assign [class="Code"] $ws2` rule was dropped (VS Code no longer used).
o.window("^([Dd]iscord)$", { workspace = "5 silent" })
o.window("^([Ss]potify)$", { workspace = "10 silent" })


-- Shared workspaces across monitors, undoing Omarchy 4.5's per-monitor
-- workspaces. See ~/.config/hypr/workspaces.lua.
require("hypr.workspaces")


-- Pre-4.5 tiling behaviour (no border-drag resizing, scratchpad slide).
-- See ~/.config/hypr/tiling.lua.
require("hypr.tiling")
