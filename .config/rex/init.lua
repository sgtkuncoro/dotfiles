-- Rex Lua configuration
-- Appearance controls via client actions and local macOS transparency/blur presets.

local DOMAIN = "com.superlogical.rex"

local function set_default(key, kind, value)
  local res, err = rex.exec({
    "/usr/bin/defaults",
    "write",
    DOMAIN,
    key,
    "-" .. kind,
    tostring(value),
  })
  if not res then
    error("defaults write failed: " .. tostring(err))
  end
  if not res.ok then
    error("defaults write exited " .. tostring(res.code) .. ": " .. tostring(res.stderr))
  end
end

local TRANSPARENCY_PRESETS = {
  off = {
    enabled = false,
  },
  subtle = {
    enabled = true,
    transparency = 15,
    blur = 120,
  },
  balanced = {
    enabled = true,
    transparency = 20,
    blur = 130,
  },
  frosted = {
    enabled = true,
    transparency = 35,
    blur = 160,
  },
  clear = {
    enabled = true,
    transparency = 45,
    blur = 100,
  },
}

rex.action({
  name = "appearance_glass",
  title = "Appearance: Use Glass Style",
  description = "Switch Rex interface material to Glass.",
  category = "Appearance",
  keywords = "glass transparent blur translucent material style",
  run = function()
    rex.client.queue("client.setting.interface.appearance.style", { value = "glass" })
  end,
})

rex.action({
  name = "appearance_classic",
  title = "Appearance: Use Classic Style",
  description = "Switch Rex interface material to Classic.",
  category = "Appearance",
  keywords = "classic opaque material style",
  run = function()
    rex.client.queue("client.setting.interface.appearance.style", { value = "classic" })
  end,
})

rex.action({
  name = "appearance_toggle_style",
  title = "Appearance: Toggle Glass / Classic Style",
  description = "Toggle between Glass and Classic interface materials.",
  category = "Appearance",
  keywords = "glass classic toggle material transparent",
  run = function()
    rex.client.queue("client.setting.interface.appearance.style")
  end,
})

rex.action({
  name = "appearance_toggle_tint",
  title = "Appearance: Toggle Theme Tint",
  description = "Toggle applying the active theme color tint to interface surfaces.",
  category = "Appearance",
  keywords = "tint theme color blend glass",
  run = function()
    rex.client.queue("client.setting.interface.appearance.tint")
  end,
})

rex.action({
  name = "appearance_transparency_preset",
  title = "Appearance: Pick Transparency & Blur Preset",
  description = "Apply a macOS window transparency and blur preset on this Mac (reopen Rex if needed).",
  category = "Appearance",
  keywords = "transparency opacity blur frosted glass preset background",
  run = function()
    local choice = rex.ui.pick({
      title = "Window Transparency & Blur Preset",
      items = {
        {
          id = "subtle",
          title = "Subtle",
          subtitle = "15% transparency, 120% blur (close to 85% opacity)",
          detail = "15% / 120%",
        },
        {
          id = "balanced",
          title = "Balanced Frosted Glass",
          subtitle = "20% transparency, 130% blur",
          detail = "20% / 130%",
        },
        {
          id = "frosted",
          title = "Strong Frosted Glass",
          subtitle = "35% transparency, 160% blur",
          detail = "35% / 160%",
        },
        {
          id = "clear",
          title = "High Transparency",
          subtitle = "45% transparency, 100% system blur",
          detail = "45% / 100%",
        },
        {
          id = "off",
          title = "Built-in Default (Off)",
          subtitle = "Disable custom transparency and blur overrides",
          detail = "Default",
        },
      },
    })

    if not choice then
      return
    end

    local preset = TRANSPARENCY_PRESETS[choice]
    if not preset then
      return
    end

    set_default("Workspace.experiments.isAdvancedAppearanceEnabled", "bool", true)
    set_default("Workspace.usesAdvancedCustomization", "bool", preset.enabled)
    if preset.enabled then
      set_default("Workspace.windowTransparencyPercent", "int", preset.transparency)
      set_default("Workspace.windowBlurPercent", "int", preset.blur)
      rex.client.queue("client.setting.interface.appearance.style", { value = "glass" })
    end
  end,
})

-- ctrl+a prefix key sequences
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>ctrl+c", "client.tab.new")
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>t", "client.toolbar.reveal")
rex.bind("ctrl+a>h", "pane.focus.left")
rex.bind("ctrl+a>j", "pane.focus.down")
rex.bind("ctrl+a>k", "pane.focus.up")
rex.bind("ctrl+a>l", "pane.focus.right")

-- tmux: tmux.reset.conf and tmux.conf.
rex.bind("ctrl+a>shift+h", "client.tab.previous")
rex.bind("ctrl+a>r", "client.tab.rename")
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "down" })
rex.bind("ctrl+a>shift+'", "session.switch")
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.tab.rename")
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("ctrl+a>,", "pane.resize", { amount = 20, direction = "left" })
rex.bind("repeat/,", "pane.resize", { amount = 20, direction = "left" })
rex.bind("ctrl+a>.", "pane.resize", { amount = 20, direction = "right" })
rex.bind("repeat/.", "pane.resize", { amount = 20, direction = "right" })

-- Ctrl+A is the normal-mode prefix; keep the existing modal bindings below.
for index = 1, 9 do
  rex.bind("ctrl+a>" .. index, "client.tab.goto", { index = index })
end
rex.bind("ctrl+a>shift+p", "pane.new_floating")
rex.bind("ctrl+a>p", "pane.float")
