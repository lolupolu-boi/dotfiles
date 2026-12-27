hl.config({
  input = {
    kb_layout    = "us",
    kb_variant   = "",
    kb_model     = "",
    kb_options   = "",
    kb_rules     = "",

    follow_mouse = 1,

    sensitivity  = 0, -- -1.0 - 1.0, 0 means no modification.

    touchpad     = {
      natural_scroll = false,
    },
  },
})

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace"
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
  name        = "epic-mouse-v1",
  sensitivity = -0.5,
})

-- Global defaults (matches stock KDE libinput defaults)
hl.config({
  input = {
    -- Note: Your kcminputrc also had RepeatDelay=250 and RepeatRate=30 for keyboard
    repeat_delay = 250,
    repeat_rate = 30,

    touchpad = {
      natural_scroll = false,          -- Stock libinput/KDE default (change to true if you use reverse scroll)
      ["tap_to_click"] = true,         -- KDE enables tap-to-click by default
      ["tap_and_drag"] = true,         -- KDE default
      disable_while_typing = true,     -- KDE default
      clickfinger_behavior = false,    -- KDE uses "Areas" (bottom-right corner = right click) by default on clickpads
      middle_button_emulation = false, -- KDE default for touchpads
      scroll_factor = 1.0,             -- KDE default scroll speed
    }
  }
})

-- Isolate your touchpad so it uses stock libinput acceleration
hl.device({
  name = "alpsps/2-alps-glidepoint", -- Verify exact string with `hyprctl devices`
  sensitivity = 0.0,                 -- Stock libinput speed (0.0)
  accel_profile = "adaptive",        -- Stock libinput/KDE acceleration curve
})
