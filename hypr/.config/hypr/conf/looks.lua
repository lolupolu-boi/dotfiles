-- LOOKS

local colors = require("colors")

hl.config({
  general = {
    gaps_in          = 2,
    gaps_out         = 4,

    border_size      = 2,

    col              = {
      active_border   = colors.active_border,
      inactive_border = colors.inactive_border,
    },

    -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
    resize_on_border = true,

    -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
    allow_tearing    = false,

    layout           = "scrolling",
  },

  decoration = {
    rounding         = 7,
    rounding_power   = 3,

    -- Change transparency of focused and unfocused windows
    active_opacity   = 1.0,
    inactive_opacity = 0.8,

    shadow           = {
      enabled      = false,
      range        = 4,
      render_power = 3,
      color        = 0xee1a1a1a,
    },

    blur             = {
      enabled  = true,
      size     = 6,
      passes   = 2,
      vibrancy = 0.1696,
    },
  },

  animations = {
    enabled = true,
  },
})

--ANIMATION

-- Bezier curves
hl.curve("smoothOut", { type = "bezier", points = { { 0.36, 0 }, { 0.66, -0.56 } } })
hl.curve("smoothIn", { type = "bezier", points = { { 0.25, 1 }, { 0.5, 1 } } })
hl.curve("overshoot", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.curve("softSnap", { type = "bezier", points = { { 0.4, 0 }, { 0.2, 1 } } })
hl.curve("fluent", { type = "bezier", points = { { 0.0, 0.0 }, { 0.2, 1.0 } } })
hl.curve("easeInOutExpo", { type = "bezier", points = { { 0.87, 0 }, { 0.13, 1 } } })

-- Global
hl.animation({ leaf = "global", enabled = true, speed = 1, bezier = "default" })

-- Windows
hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "overshoot", style = "popin 80%" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 5, bezier = "overshoot", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "smoothOut", style = "popin 95%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4, bezier = "softSnap" })

-- Layers
hl.animation({ leaf = "layersIn", enabled = true, speed = 7, bezier = "smoothIn", style = "slide top" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 8, bezier = "softSnap", style = "slide bottom" })

-- Fade
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "smoothIn" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 4, bezier = "smoothIn" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 4, bezier = "smoothOut" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 4, bezier = "smoothIn" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 4, bezier = "smoothIn" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 4, bezier = "smoothIn" })
hl.animation({ leaf = "fadeDpms", enabled = true, speed = 4, bezier = "smoothIn" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 3, bezier = "softSnap" })

-- Workspaces
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "overshoot", style = "slidefade 30%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 5, bezier = "overshoot", style = "slidefadevert 30%" })

--misc again

hl.config({
  dwindle = {
    preserve_split = true, -- You probably want this
  },
})

hl.config({
  master = {
    new_status = "master",
  },
})

hl.config({
  scrolling = {
    fullscreen_on_one_column = true,
  },
})


hl.layer_rule({
  name = "notification-animations",
  match = { namespace = "swaync-control-center" },
  animation = "slide top"
})

hl.layer_rule({ name = "hyprpicker-noanim", match = { namespace = "hyprpicker" }, no_anim = true })
hl.layer_rule({ name = "selection-popin", match = { namespace = "selection" }, animation = "popin 80%" })
hl.layer_rule({ name = "waybar-quirk", match = { namespace = "waybar" }, animation = "slide top" })
