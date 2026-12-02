---@module "eggfriedrice.treesitter"
---@author eggfriedrice24
---@license MIT

local M = {}

---Treesitter captures. Role map: cool quiet text, one warm family for
---structure, very few other hues.
---fg = names: variables, parameters, fields, properties, object keys, modules;
---yellow (yolk) = calls, and definitions in bold (functions, methods);
---yellow_bright (pale yolk) = declaration keywords (const, function, import,
---type, local, #include) and types;
---blue = control flow (if, for, return, throw, await, not, or), JSX/HTML
---attributes, decorators and doc-comment tags, and the non-literal parts of
---strings (escapes, format verbs, ${ } braces);
---red (rose) = literals (numbers, booleans, nil, constants) and tags;
---green = strings; fg_dark = operators and punctuation.
---@param c table
---@param config eggfriedrice.Config
---@return table<string, vim.api.keyset.highlight>
function M.get(c, config)
	local definition = { fg = c.yellow, bold = true }
	local declare = { fg = c.yellow_bright }
	local type = { fg = c.yellow_bright }
	local control = { fg = c.blue }
	local literal = { fg = c.red }

	return {
		-- Names are text
		["@variable"] = { fg = c.fg },
		["@variable.builtin"] = literal, -- this, self, super
		["@variable.parameter"] = { fg = c.fg },
		["@variable.parameter.builtin"] = literal, -- _, it, arguments
		["@variable.member"] = { fg = c.fg },
		["@property"] = { fg = c.fg }, -- object keys, struct fields, yaml/json/toml keys

		-- Literals and named literals
		["@constant"] = literal,
		["@constant.builtin"] = literal, -- nil, null, None, iota
		["@constant.macro"] = literal,
		["@number"] = literal,
		["@number.float"] = literal,
		["@boolean"] = literal,

		-- Modules are names (Go packages, Lua vim, Python modules, TS namespaces)
		["@module"] = { fg = c.fg },
		["@module.builtin"] = { fg = c.fg },

		-- Labels (goto labels, loop labels, yaml anchors) go with control flow
		["@label"] = control,

		-- Strings, and the parts of them that are not literal text
		["@string"] = { fg = c.green },
		["@string.documentation"] = { fg = c.green },
		["@string.regexp"] = control,
		["@string.escape"] = control,
		["@string.special"] = control,
		["@string.special.symbol"] = literal, -- :symbols are literals
		["@string.special.url"] = { fg = c.blue, underline = true },
		["@character"] = { fg = c.green },
		["@character.special"] = control, -- wildcards, `_` placeholders
		["@character.printf"] = control, -- %q, %w, {}

		-- Types, being declared or used
		["@type"] = type,
		["@type.builtin"] = type,
		["@type.definition"] = type,

		-- Attributes (decorators, #[derive], @Override)
		["@attribute"] = control,
		["@attribute.builtin"] = control,

		-- Functions: calls in the yolk, definitions bold
		["@function"] = definition,
		["@function.method"] = definition,
		["@function.call"] = { fg = c.yellow },
		["@function.method.call"] = { fg = c.yellow },
		["@function.builtin"] = { fg = c.yellow }, -- print, len, require, pairs
		["@function.macro"] = { fg = c.yellow }, -- println!, vec!

		-- Constructors (new Foo, Rust variants) are types; in JSX the component tags
		["@constructor"] = type,
		["@constructor.tsx"] = { fg = c.red },
		["@constructor.jsx"] = { fg = c.red },
		["@constructor.lua"] = { fg = c.fg_dark }, -- the { } of a table constructor

		-- Operators recede with the punctuation
		["@operator"] = { fg = c.fg_dark },

		-- Keywords. Declarations pale yolk, control flow blue. Every subcapture
		-- is set, so runtime default links (@keyword.operator -> Operator)
		-- cannot pull one toward another role. Lua's `end` and `then` follow
		-- their construct: function end pale yolk, if/for end blue.
		["@keyword"] = declare, -- const, let, var, local, struct, enum
		["@keyword.function"] = declare, -- function, func, fn, def
		["@keyword.import"] = declare, -- import, export, from, as, package, use
		["@keyword.export"] = declare,
		["@keyword.type"] = declare, -- type, interface, struct, class
		["@keyword.modifier"] = declare, -- pub, mut, static, async, readonly
		["@keyword.directive"] = declare, -- #include, #pragma
		["@keyword.directive.define"] = declare,
		["@keyword.conditional"] = control, -- if, else, switch, case, then
		["@keyword.conditional.ternary"] = { fg = c.fg_dark }, -- ? : are operators
		["@keyword.repeat"] = control, -- for, while, break, continue
		["@keyword.return"] = control,
		["@keyword.exception"] = control, -- throw, try, catch
		["@keyword.coroutine"] = control, -- await, yield, go, defer
		["@keyword.operator"] = control, -- and, or, not, in, typeof, new
		["@keyword.debug"] = control,

		-- Doc-comment tags in injected luadoc and jsdoc (@param, @return)
		["@keyword.luadoc"] = control,
		["@keyword.jsdoc"] = control,
		["@keyword.return.luadoc"] = control,

		-- Punctuation recedes, except embedding braces (template ${ }, JSX
		-- { }, f-string { }, shell $var)
		["@punctuation.delimiter"] = { fg = c.fg_dark },
		["@punctuation.bracket"] = { fg = c.fg_dark },
		["@punctuation.special"] = control,

		-- Comments
		["@comment"] = { fg = c.comment, italic = config.italic_comments },
		["@comment.documentation"] = { fg = c.comment, italic = config.italic_comments },
		["@comment.error"] = { fg = c.bg, bg = c.error, bold = true },
		["@comment.warning"] = { fg = c.bg, bg = c.warning, bold = true },
		["@comment.todo"] = { fg = c.bg, bg = c.yellow, bold = true },
		["@comment.note"] = { fg = c.bg, bg = c.info, bold = true },

		-- Markup: headings yolk, inline code and links pale yolk, emphasis by
		-- weight and slant, list markers blue
		["@markup.strong"] = { fg = c.fg_bright, bold = true },
		["@markup.italic"] = { fg = c.fg, italic = true },
		["@markup.strikethrough"] = { strikethrough = true },
		["@markup.underline"] = { underline = true },
		["@markup.heading"] = { fg = c.yellow, bold = true },
		["@markup.heading.1"] = { fg = c.yellow, bold = true },
		["@markup.heading.2"] = { fg = c.yellow, bold = true },
		["@markup.heading.3"] = { fg = c.yellow, bold = true },
		["@markup.heading.4"] = { fg = c.yellow, bold = true },
		["@markup.heading.5"] = { fg = c.yellow, bold = true },
		["@markup.heading.6"] = { fg = c.yellow, bold = true },
		["@markup.quote"] = { fg = c.comment, italic = true },
		["@markup.math"] = { fg = c.yellow_bright },
		["@markup.link"] = { fg = c.yellow_bright },
		["@markup.link.label"] = { fg = c.yellow_bright, underline = true },
		["@markup.link.url"] = { fg = c.comment, underline = true },
		["@markup.raw"] = { fg = c.yellow_bright },
		["@markup.raw.block"] = { fg = c.fg },
		["@markup.list"] = control,
		["@markup.list.checked"] = { fg = c.green },
		["@markup.list.unchecked"] = { fg = c.fg_dark },

		-- Diff
		["@diff.plus"] = { fg = c.git_add },
		["@diff.minus"] = { fg = c.git_delete },
		["@diff.delta"] = { fg = c.git_change },

		-- Tags (HTML, JSX/TSX): rose names, blue attributes
		["@tag"] = { fg = c.red },
		["@tag.builtin"] = { fg = c.red },
		["@tag.attribute"] = control,
		["@tag.delimiter"] = { fg = c.fg_dark },

		-- CSS/SCSS: property names are text, class and id selectors are the
		-- pale yolk of declarations, values are literals, pseudo classes and
		-- elements blue; tag selectors stay rose via @tag
		["@property.css"] = { fg = c.fg },
		["@property.scss"] = { fg = c.fg },
		["@type.css"] = type,
		["@type.scss"] = type,
		["@constant.css"] = literal,
		["@constant.scss"] = literal,
		["@attribute.css"] = control,
		["@attribute.scss"] = control,
	}
end

return M
