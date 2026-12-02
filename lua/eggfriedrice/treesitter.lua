---@module "eggfriedrice.treesitter"
---@author eggfriedrice24
---@license MIT

local M = {}

---Treesitter captures. Role map, about three colours to a line:
---fg = names: variables, parameters, fields, properties, object keys, operators;
---yellow = calls, and definitions in bold (functions, methods, types);
---orange = declaration keywords (const, function, import, type, local),
---literals (numbers, booleans, nil, constants) and JSX/HTML attributes;
---red (rose) = control flow (if, for, return, throw, await, not, or) and tags;
---blue = types; green = strings; cyan = modules and the non-literal parts of
---strings (escapes, format verbs, ${ } braces); purple = this/self,
---decorators, labels, doc-comment tags; fg_dark = punctuation.
---@param c table
---@param config eggfriedrice.Config
---@return table<string, vim.api.keyset.highlight>
function M.get(c, config)
	local definition = { fg = c.yellow, bold = true }
	local declare = { fg = c.orange }
	local control = { fg = c.red }

	return {
		-- Names are text
		["@variable"] = { fg = c.fg },
		["@variable.builtin"] = { fg = c.purple }, -- this, self, super
		["@variable.parameter"] = { fg = c.fg },
		["@variable.parameter.builtin"] = { fg = c.purple }, -- _, it, arguments
		["@variable.member"] = { fg = c.fg },
		["@property"] = { fg = c.fg }, -- object keys, struct fields, yaml/json/toml keys

		-- Literals and named literals
		["@constant"] = { fg = c.orange },
		["@constant.builtin"] = { fg = c.orange }, -- nil, null, None, iota
		["@constant.macro"] = { fg = c.orange },
		["@number"] = { fg = c.orange },
		["@number.float"] = { fg = c.orange },
		["@boolean"] = { fg = c.orange },

		-- Modules (Go packages, Lua vim, Python modules, TS namespaces)
		["@module"] = { fg = c.cyan },
		["@module.builtin"] = { fg = c.cyan },

		-- Labels (goto labels, loop labels, yaml anchors)
		["@label"] = { fg = c.purple },

		-- Strings, and the parts of them that are not literal text
		["@string"] = { fg = c.green },
		["@string.documentation"] = { fg = c.green },
		["@string.regexp"] = { fg = c.cyan },
		["@string.escape"] = { fg = c.cyan },
		["@string.special"] = { fg = c.cyan },
		["@string.special.symbol"] = { fg = c.orange }, -- :symbols are literals
		["@string.special.url"] = { fg = c.cyan, underline = true },
		["@character"] = { fg = c.green },
		["@character.special"] = { fg = c.cyan }, -- wildcards, `_` placeholders
		["@character.printf"] = { fg = c.cyan }, -- %q, %w, {}

		-- Types (usages); a type being declared is a definition
		["@type"] = { fg = c.blue },
		["@type.builtin"] = { fg = c.blue },
		["@type.definition"] = definition,

		-- Attributes (decorators, #[derive], @Override)
		["@attribute"] = { fg = c.purple },
		["@attribute.builtin"] = { fg = c.purple },

		-- Functions: calls in the yolk, definitions bold
		["@function"] = definition,
		["@function.method"] = definition,
		["@function.call"] = { fg = c.yellow },
		["@function.method.call"] = { fg = c.yellow },
		["@function.builtin"] = { fg = c.yellow }, -- print, len, require, pairs
		["@function.macro"] = { fg = c.yellow }, -- println!, vec!

		-- Constructors (new Foo, Rust variants); in JSX the component tags
		["@constructor"] = { fg = c.blue },
		["@constructor.tsx"] = { fg = c.red },
		["@constructor.jsx"] = { fg = c.red },
		["@constructor.lua"] = { fg = c.fg_dark }, -- the { } of a table constructor

		["@operator"] = { fg = c.fg },

		-- Keywords. Declarations orange, control flow rose. Every subcapture
		-- is set, so runtime default links (@keyword.operator -> Operator)
		-- cannot pull one toward another role. Lua's `end` and `then` follow
		-- their construct: function end orange, if/for end rose.
		["@keyword"] = declare, -- const, let, var, local, struct, enum
		["@keyword.function"] = declare, -- function, func, fn, def
		["@keyword.import"] = declare, -- import, export, from, as, package, use
		["@keyword.export"] = declare,
		["@keyword.type"] = declare, -- type, interface, struct, class
		["@keyword.modifier"] = declare, -- pub, mut, static, async, readonly
		["@keyword.directive"] = declare,
		["@keyword.directive.define"] = declare,
		["@keyword.conditional"] = control, -- if, else, switch, case, then
		["@keyword.conditional.ternary"] = control,
		["@keyword.repeat"] = control, -- for, while, break, continue
		["@keyword.return"] = control,
		["@keyword.exception"] = control, -- throw, try, catch
		["@keyword.coroutine"] = control, -- await, yield, go, defer
		["@keyword.operator"] = control, -- and, or, not, in, typeof, new
		["@keyword.debug"] = control,

		-- Doc-comment tags in injected luadoc and jsdoc (@param, @return)
		["@keyword.luadoc"] = { fg = c.purple },
		["@keyword.jsdoc"] = { fg = c.purple },
		["@keyword.return.luadoc"] = { fg = c.purple },

		-- Punctuation recedes, except embedding braces (template ${ }, JSX
		-- { }, f-string { }, shell $var)
		["@punctuation.delimiter"] = { fg = c.fg_dark },
		["@punctuation.bracket"] = { fg = c.fg_dark },
		["@punctuation.special"] = { fg = c.cyan },

		-- Comments
		["@comment"] = { fg = c.comment, italic = config.italic_comments },
		["@comment.documentation"] = { fg = c.comment, italic = config.italic_comments },
		["@comment.error"] = { fg = c.bg, bg = c.error, bold = true },
		["@comment.warning"] = { fg = c.bg, bg = c.warning, bold = true },
		["@comment.todo"] = { fg = c.bg, bg = c.yellow, bold = true },
		["@comment.note"] = { fg = c.bg, bg = c.info, bold = true },

		-- Markup: headings yolk, emphasis by weight and slant, code cyan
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
		["@markup.math"] = { fg = c.cyan },
		["@markup.link"] = { fg = c.blue },
		["@markup.link.label"] = { fg = c.blue, underline = true },
		["@markup.link.url"] = { fg = c.comment, underline = true },
		["@markup.raw"] = { fg = c.cyan },
		["@markup.raw.block"] = { fg = c.fg },
		["@markup.list"] = { fg = c.orange },
		["@markup.list.checked"] = { fg = c.green },
		["@markup.list.unchecked"] = { fg = c.fg_dark },

		-- Diff
		["@diff.plus"] = { fg = c.git_add },
		["@diff.minus"] = { fg = c.git_delete },
		["@diff.delta"] = { fg = c.git_change },

		-- Tags (HTML, JSX/TSX): rose names, orange attributes
		["@tag"] = { fg = c.red },
		["@tag.builtin"] = { fg = c.red },
		["@tag.attribute"] = { fg = c.orange },
		["@tag.delimiter"] = { fg = c.fg_dark },

		-- CSS/SCSS: property names are text, class and id selectors take the
		-- attribute orange, pseudo classes and elements are cyan; tag
		-- selectors stay rose via @tag
		["@property.css"] = { fg = c.fg },
		["@property.scss"] = { fg = c.fg },
		["@type.css"] = { fg = c.orange },
		["@type.scss"] = { fg = c.orange },
		["@constant.css"] = { fg = c.orange },
		["@constant.scss"] = { fg = c.orange },
		["@attribute.css"] = { fg = c.cyan },
		["@attribute.scss"] = { fg = c.cyan },
	}
end

return M
