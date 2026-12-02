---@module "eggfriedrice.lsp"
---@author eggfriedrice24
---@license MIT

local util = require("eggfriedrice.util")

local M = {}

---Diagnostics and LSP semantic tokens. Semantic tokens override
---treesitter (rust-analyzer, gopls, jdtls, ts_ls, lua_ls and
---basedpyright all send them), so they must follow the same role map.
---@param c table
---@param config eggfriedrice.Config
---@return table<string, vim.api.keyset.highlight>
function M.get(c, config)
	return {
		-- Diagnostics
		DiagnosticError = { fg = c.error },
		DiagnosticWarn = { fg = c.warning },
		DiagnosticInfo = { fg = c.info },
		DiagnosticHint = { fg = c.hint },
		DiagnosticOk = { fg = c.green },
		DiagnosticUnnecessary = { fg = c.comment },
		DiagnosticDeprecated = { strikethrough = true, sp = c.fg_dark },
		-- DiagnosticSign* and DiagnosticFloating* default-link to the
		-- groups above, so they are not repeated here.

		-- Diagnostic virtual text
		DiagnosticVirtualTextError = { fg = c.error, bg = util.blend(c.error, c.bg, 0.10) },
		DiagnosticVirtualTextWarn = { fg = c.warning, bg = util.blend(c.warning, c.bg, 0.10) },
		DiagnosticVirtualTextInfo = { fg = c.info, bg = util.blend(c.info, c.bg, 0.10) },
		DiagnosticVirtualTextHint = { fg = c.hint, bg = util.blend(c.hint, c.bg, 0.10) },
		DiagnosticVirtualTextOk = { fg = c.green, bg = util.blend(c.green, c.bg, 0.10) },

		-- Diagnostic underlines
		DiagnosticUnderlineError = { undercurl = true, sp = c.error },
		DiagnosticUnderlineWarn = { undercurl = true, sp = c.warning },
		DiagnosticUnderlineInfo = { undercurl = true, sp = c.info },
		DiagnosticUnderlineHint = { undercurl = true, sp = c.hint },
		DiagnosticUnderlineOk = { undercurl = true, sp = c.green },

		-- LSP references
		LspReferenceText = { bg = c.selection },
		LspReferenceRead = { bg = c.selection },
		LspReferenceWrite = { bg = c.selection },
		LspReferenceTarget = { bg = c.selection },

		-- LSP UI
		LspSignatureActiveParameter = { fg = c.yellow, bold = true },
		LspCodeLens = { fg = c.comment },
		LspCodeLensSeparator = { fg = c.fg_gutter },
		LspInlayHint = { fg = c.comment },
		LspInfoBorder = { fg = c.border },

		-- Semantic tokens: types (pale yolk)
		["@lsp.type.class"] = { fg = c.yellow_bright },
		["@lsp.type.interface"] = { fg = c.yellow_bright },
		["@lsp.type.struct"] = { fg = c.yellow_bright },
		["@lsp.type.enum"] = { fg = c.yellow_bright },
		["@lsp.type.union"] = { fg = c.yellow_bright }, -- rust-analyzer
		["@lsp.type.type"] = { fg = c.yellow_bright },
		["@lsp.type.typeAlias"] = { fg = c.yellow_bright },
		["@lsp.type.typeParameter"] = { fg = c.yellow_bright },
		["@lsp.type.builtinType"] = { fg = c.yellow_bright }, -- rust-analyzer: i32, str
		["@lsp.type.record"] = { fg = c.yellow_bright }, -- jdtls

		-- Semantic tokens: modules are names (text)
		["@lsp.type.namespace"] = { fg = c.fg }, -- Go packages, Python modules
		["@lsp.type.toolModule"] = { fg = c.fg }, -- rust-analyzer: #[rustfmt::skip]

		-- Semantic tokens: callables (yellow); a declaration keeps the bold
		-- treesitter gives definitions, and says so itself where it can
		["@lsp.type.function"] = { fg = c.yellow },
		["@lsp.type.method"] = { fg = c.yellow },
		["@lsp.type.member"] = { fg = c.yellow }, -- ts_ls: methods and function-valued keys
		["@lsp.type.macro"] = { fg = c.yellow }, -- rust-analyzer: println!
		["@lsp.type.procMacro"] = { fg = c.yellow },
		["@lsp.type.magicFunction"] = { fg = c.yellow }, -- basedpyright: __init__
		["@lsp.typemod.function.declaration"] = { fg = c.yellow, bold = true },
		["@lsp.typemod.method.declaration"] = { fg = c.yellow, bold = true },
		["@lsp.typemod.function.defaultLibrary"] = { fg = c.yellow }, -- len, append, require
		["@lsp.typemod.method.defaultLibrary"] = { fg = c.yellow },

		-- Semantic tokens: keywords. Servers send few; the ones they do send
		-- are mostly declarations and modifiers (jdtls public, static)
		["@lsp.type.keyword"] = { fg = c.yellow_bright },
		["@lsp.type.modifier"] = { fg = c.yellow_bright },

		-- Semantic tokens: this/self are literals (rose); annotations, lifetimes
		-- and labels go with control flow (blue)
		["@lsp.type.selfKeyword"] = { fg = c.red }, -- rust-analyzer: self
		["@lsp.type.selfTypeKeyword"] = { fg = c.red }, -- rust-analyzer: Self
		["@lsp.type.selfParameter"] = { fg = c.red }, -- basedpyright: self
		["@lsp.type.clsParameter"] = { fg = c.red }, -- basedpyright: cls
		["@lsp.type.decorator"] = { fg = c.blue },
		["@lsp.type.annotation"] = { fg = c.blue }, -- jdtls: @Override
		["@lsp.type.lifetime"] = { fg = c.blue }, -- rust-analyzer: 'a
		["@lsp.type.derive"] = { fg = c.blue }, -- rust-analyzer: #[derive(Debug)]
		["@lsp.type.deriveHelper"] = { fg = c.blue },
		["@lsp.type.builtinAttribute"] = { fg = c.blue },
		["@lsp.type.label"] = { fg = c.blue }, -- rust-analyzer: 'outer

		-- Semantic tokens: the parts of a string that are not text (blue)
		["@lsp.type.escapeSequence"] = { fg = c.blue }, -- rust-analyzer
		["@lsp.type.formatSpecifier"] = { fg = c.blue }, -- rust-analyzer: {} in println!

		-- Semantic tokens: literals (rose)
		["@lsp.type.enumMember"] = { fg = c.red },
		["@lsp.type.builtinConstant"] = { fg = c.red }, -- basedpyright: True, None

		-- Semantic tokens: names stay with treesitter. Servers send
		-- SCREAMING_CASE constants as variables, and lua_ls sends a called
		-- field as a property: colouring these would repaint constants plain
		-- and calls as text.
		["@lsp.type.variable"] = {},
		["@lsp.type.parameter"] = {},
		["@lsp.type.property"] = {},
		["@lsp.type.recordComponent"] = {}, -- jdtls
		["@lsp.type.annotationMember"] = {}, -- jdtls

		-- Semantic token modifiers. @lsp.mod.readonly italic is
		-- deliberately not set: rust-analyzer marks most bindings
		-- readonly and the buffer turns italic.
		["@lsp.mod.deprecated"] = { strikethrough = true },
	}
end

return M
