-- eggfriedrice for Lua
-- generated from lua/eggfriedrice/colors.lua and typography.lua by `make extras`; do not edit by hand
-- install: put it on your Lua path and `require("eggfriedrice")` (Hyprland's Lua config, wezterm, ...)

local M = {}

M.rgb = {}
M.rgb.bg_dark = "rgb(080b13)"
M.rgb.bg = "rgb(0d111a)"
M.rgb.bg_light = "rgb(182030)"
M.rgb.selection = "rgb(22314e)"
M.rgb.fg_gutter = "rgb(3e4757)"
M.rgb.fg_gutter_ui = "rgb(5b6577)"
M.rgb.border = "rgb(576173)"
M.rgb.fg = "rgb(b5c0d3)"
M.rgb.fg_dark = "rgb(8590a2)"
M.rgb.fg_bright = "rgb(dfe7f4)"
M.rgb.comment = "rgb(5a6889)"
M.rgb.yellow = "rgb(ffc940)"
M.rgb.orange = "rgb(f8a16b)"
M.rgb.green = "rgb(93d67b)"
M.rgb.cyan = "rgb(65d9d9)"
M.rgb.blue = "rgb(7db6fe)"
M.rgb.purple = "rgb(bb8eec)"
M.rgb.red = "rgb(e58b97)"
M.rgb.red_bright = "rgb(fa9eaa)"
M.rgb.green_bright = "rgb(a6ea8e)"
M.rgb.yellow_bright = "rgb(ffdf88)"
M.rgb.blue_bright = "rgb(9fc9ff)"
M.rgb.purple_bright = "rgb(cea2fe)"
M.rgb.cyan_bright = "rgb(7aeded)"
M.rgb.search = "rgb(423922)"
M.rgb.search_selected = "rgb(c19832)"
M.rgb.scope = "rgb(374157)"
M.rgb.diff_add = "rgb(23361d)"
M.rgb.diff_change = "rgb(172435)"
M.rgb.diff_delete = "rgb(341117)"
M.rgb.diff_text = "rgb(203a5b)"

M.alpha = {}
M.alpha.bg_dark = "080b13"
M.alpha.bg = "0d111a"
M.alpha.bg_light = "182030"
M.alpha.selection = "22314e"
M.alpha.fg_gutter = "3e4757"
M.alpha.fg_gutter_ui = "5b6577"
M.alpha.border = "576173"
M.alpha.fg = "b5c0d3"
M.alpha.fg_dark = "8590a2"
M.alpha.fg_bright = "dfe7f4"
M.alpha.comment = "5a6889"
M.alpha.yellow = "ffc940"
M.alpha.orange = "f8a16b"
M.alpha.green = "93d67b"
M.alpha.cyan = "65d9d9"
M.alpha.blue = "7db6fe"
M.alpha.purple = "bb8eec"
M.alpha.red = "e58b97"
M.alpha.red_bright = "fa9eaa"
M.alpha.green_bright = "a6ea8e"
M.alpha.yellow_bright = "ffdf88"
M.alpha.blue_bright = "9fc9ff"
M.alpha.purple_bright = "cea2fe"
M.alpha.cyan_bright = "7aeded"
M.alpha.search = "423922"
M.alpha.search_selected = "c19832"
M.alpha.scope = "374157"
M.alpha.diff_add = "23361d"
M.alpha.diff_change = "172435"
M.alpha.diff_delete = "341117"
M.alpha.diff_text = "203a5b"

M.hex = {}
M.hex.bg_dark = "#080b13"
M.hex.bg = "#0d111a"
M.hex.bg_light = "#182030"
M.hex.selection = "#22314e"
M.hex.fg_gutter = "#3e4757"
M.hex.fg_gutter_ui = "#5b6577"
M.hex.border = "#576173"
M.hex.fg = "#b5c0d3"
M.hex.fg_dark = "#8590a2"
M.hex.fg_bright = "#dfe7f4"
M.hex.comment = "#5a6889"
M.hex.yellow = "#ffc940"
M.hex.orange = "#f8a16b"
M.hex.green = "#93d67b"
M.hex.cyan = "#65d9d9"
M.hex.blue = "#7db6fe"
M.hex.purple = "#bb8eec"
M.hex.red = "#e58b97"
M.hex.red_bright = "#fa9eaa"
M.hex.green_bright = "#a6ea8e"
M.hex.yellow_bright = "#ffdf88"
M.hex.blue_bright = "#9fc9ff"
M.hex.purple_bright = "#cea2fe"
M.hex.cyan_bright = "#7aeded"
M.hex.search = "#423922"
M.hex.search_selected = "#c19832"
M.hex.scope = "#374157"
M.hex.diff_add = "#23361d"
M.hex.diff_change = "#172435"
M.hex.diff_delete = "#341117"
M.hex.diff_text = "#203a5b"

M.font = {}
M.font.ui = "Atkinson Hyperlegible Next"
M.font.mono = "Cartograph CF"
M.font.icon = "JetBrainsMono Nerd Font Propo"
M.font.emoji = "Noto Color Emoji"

M.font_weight = {}
M.font_weight.ui = 500
M.font_weight.emphasis = 600

M.font_size = {}
M.font_size.xs = 9
M.font_size.sm = 10
M.font_size.md = 11
M.font_size.lg = 13

-- top-level names are the rgb() view, so `require("eggfriedrice").yellow` works
setmetatable(M, { __index = M.rgb })

return M
