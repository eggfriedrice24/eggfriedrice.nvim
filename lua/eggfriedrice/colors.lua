---@module "eggfriedrice.colors"
---@author eggfriedrice24
---@license MIT

local util = require("eggfriedrice.util")

local M = {}

---Build the palette. Derived values are computed before the `on_colors`
---hook runs, so the hook receives the complete table and can override
---anything, including derived backgrounds.
---@param config? eggfriedrice.Config
---@return table
function M.get(config)
	-- OKLCH on five lightness tiers: surfaces 0.15-0.32, gutter 0.40-0.50,
	-- receding 0.60-0.70, accents 0.72-0.82 (chroma 0.10-0.14), text
	-- 0.82-0.93. The yolk sits above them all at L 0.86, C 0.157.
	local c = {
		-- Surfaces (the navy is fixed)
		bg = "#0d111a",
		bg_dark = "#080b13", -- floats, sidebars, statusline
		bg_light = "#182030", -- cursorline (a band that reads), colorcolumn, raised bar blocks
		fg = "#b5c0d3", -- cool grey-blue: identifiers, prose; sits back so the warm accents read warm (10.3:1)
		fg_dark = "#8590a2", -- punctuation and operators, same cool hue
		fg_gutter = "#3e4757", -- decorative: whitespace, indent guides, scrollbar thumbs (2:1)
		fg_gutter_ui = "#5b6577", -- readable gutter: line numbers, splits, inactive statusline (3.2:1)

		-- Accents. In code: one warm family for structure (yolk calls and
		-- definitions, pale yolk declarations and types), blue control flow,
		-- rose literals and tags, green strings. Orange, cyan and purple serve
		-- the UI (modes, folders, diagnostics, ANSI) and stay out of code.
		yellow = "#ffc940", -- yolk, fixed: calls and definitions, headings, cursor (12.3:1)
		orange = "#f8a16b", -- UI: modes, ANSI (9.3:1)
		red = "#e58b97", -- rose: numbers, booleans, nil, constants, tags (7.6:1)
		green = "#93d67b", -- strings (10.9:1)
		cyan = "#65d9d9", -- UI: hints, ANSI (11.2:1)
		blue = "#7db6fe", -- control flow, attributes, escapes; info and git change (9:1)
		purple = "#bb8eec", -- UI: modes, ANSI (7.4:1)

		-- Bright tier: ANSI 9-15 in :terminal and the terminal extras.
		-- Each accent lifted 0.06 OKLCH lightness with hue held (clipped
		-- to the gamut), so bold terminal text reads as the same colour.
		red_bright = "#fa9eaa",
		green_bright = "#a6ea8e",
		yellow_bright = "#ffdf88", -- pale yolk: declaration keywords and types in code (14.5:1)
		blue_bright = "#9fc9ff",
		purple_bright = "#cea2fe",
		cyan_bright = "#7aeded",
		fg_bright = "#dfe7f4", -- bold markup, ANSI 15

		-- Semantic
		comment = "#7786a8", -- slate-blue cursive: the cool family one step down (5.2:1)
		selection = "#22314e", -- Visual, references, the picker's current row (fg on it 7.6:1)
		border = "#576173", -- float and popup edges, 3:1, not an accent

		none = "NONE",
	}

	-- Current search match: a lit gold that carries dark text at 7:1
	c.search_selected = util.tint(c.yellow, 0.700, 0.125)

	-- Diagnostic: error is the most saturated colour in the theme, warning a
	-- mustard below the yolk, hint a dimmed cyan
	c.error = util.tint(c.red, 0.655, 0.165)
	c.warning = util.tint(c.yellow, 0.760, 0.150)
	c.info = c.blue
	c.hint = util.tint(c.cyan, 0.725, 0.060)

	-- Git: delete darker than add, change blue (not the yolk)
	c.git_add = c.green
	c.git_change = c.blue
	c.git_delete = util.tint(c.red, 0.650, 0.130)

	-- Derived backgrounds, by OKLCH lightness and chroma in each accent's hue.
	-- add/change/delete/text serve :diff; the line_ and char_ pairs serve the
	-- review view, where whole changed lines only whisper and the changed words
	-- carry the colour.
	c.diff = {
		add = util.tint(c.green, 0.310, 0.050),
		change = util.tint(c.blue, 0.258, 0.036),
		delete = util.tint(c.red, 0.235, 0.056),
		text = util.tint(c.blue, 0.345, 0.066),
		line_add = util.tint(c.green, 0.220, 0.028),
		line_delete = util.tint(c.red, 0.200, 0.032),
		char_add = util.tint(c.green, 0.350, 0.075),
		char_delete = util.tint(c.red, 0.275, 0.085),
		line_move = util.tint(c.blue, 0.215, 0.030),
	}
	c.search = util.blend(c.yellow, c.bg, 0.22)
	c.scope = util.blend(c.comment, c.bg, 0.55)

	if config and config.on_colors then
		config.on_colors(c)
	end

	return c
end

return M
