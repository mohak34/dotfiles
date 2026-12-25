-- Illustration only. Match local outputs and modes with `hyprctl monitors all`.
-- Use the hyprmoncfg panel to generate a profile; keep a working internal display.
omarchy_monitor_panel_settings = false
o.rebind("SUPER + SLASH", "Monitor scaling up", "hyprmoncfg scale up")
o.rebind("SUPER + ALT + SLASH", "Monitor scaling down", "hyprmoncfg scale down")
hl.monitor({
  output = "EXAMPLE-1", mode = "2560x1440@165.00", position = "-5120x0",
  scale = 1, vrr = 0, sdr_min_luminance = 0.2, sdr_max_luminance = 80,
})
hl.monitor({
  output = "EXAMPLE-2", mode = "2560x1440@143.97", position = "-2560x0",
  scale = 1, vrr = 0, sdr_min_luminance = 0.2, sdr_max_luminance = 80,
})
