---@module "eggfriedrice.extra.bat"
---@license MIT

local util = require("eggfriedrice.util")

local M = {}

-- Global tmTheme settings, snake_case here and camelCase in the XML.
local settings = {
	"background",
	"foreground",
	"caret",
	"selection",
	"line_highlight",
	"gutter",
	"gutter_foreground",
	"find_highlight",
	"find_highlight_foreground",
	"invisibles",
}

-- Scope selectors per rule, following the Sublime Text conventions bat's
-- syntaxes use. Punctuation is muted like the editor, but string
-- delimiters keep the string color so quotes are not greyed out.
--
-- The token kinds follow the editor's tree-sitter captures: control
-- keywords are blue and declaration keywords (storage, imports) and types
-- pale yolk, literals rose, names and modules plain text, operators muted,
-- a regex is blue with muted delimiters, interpolation marks are blue. A
-- grammar scores a selector by
-- the atoms of its deepest match, so a selector inside a regex repeats the
-- atoms of the rule it must beat (keyword.operator,
-- constant.character.escape), and imports, which most grammars file under
-- keyword.control, name their own deeper atoms.
local scopes = {
	comment = { "Comment", "comment, punctuation.definition.comment" },
	string = { "String", "string" },
	escape = { "Escape", "constant.character.escape" },
	enum_member = { "Enum member", "variable.other.enummember, entity.name.enum-member, constant.other.enum" },
	keyword = { "Keyword", "keyword, keyword.control, keyword.other" },
	import = {
		"Import",
		"keyword.control.import, keyword.control.export, keyword.control.from, keyword.control.as, keyword.other.import, keyword.other.package, keyword.declaration",
	},
	module = { "Module", "entity.name.namespace, entity.name.package, support.module, entity.name.module" },
	storage = { "Storage", "storage, storage.type, storage.modifier" },
	decorator = {
		"Decorator",
		"meta.annotation, storage.type.annotation, punctuation.definition.annotation, entity.name.function.decorator, meta.decorator",
	},
	["function"] = { "Function", "entity.name.function, support.function, meta.function-call, variable.function" },
	type = {
		"Type",
		"entity.name.type, entity.name.class, entity.name.struct, entity.name.enum, entity.name.interface, support.type, support.class, entity.other.inherited-class, meta.generic, meta.path",
	},
	constant = {
		"Constant",
		"constant, constant.language, support.constant, variable.language, variable.other.constant.object",
	},
	number = { "Number", "constant.numeric" },
	attribute = { "Attribute", "entity.other.attribute-name" },
	variable = { "Variable", "variable, variable.other, variable.parameter, meta.function-call.arguments" },
	property = {
		"Property",
		"variable.other.member, variable.other.property, variable.other.object.property, support.type.property-name, meta.object-literal.key, entity.name.label, entity.name.table, meta.mapping.key string, meta.tag.key string",
	},
	label = { "Label", "storage.modifier.lifetime, entity.name.lifetime" },
	tag = { "Tag", "entity.name.tag, punctuation.definition.tag" },
	operator = { "Operator", "keyword.operator, punctuation.definition.key-value" },
	keyword_operator = { "Keyword operator", "keyword.operator.ternary, keyword.operator.new" },
	punctuation = {
		"Punctuation",
		"punctuation.separator, punctuation.terminator, punctuation.accessor, punctuation.section, meta.brace, punctuation.definition.block, punctuation.definition.parameters, punctuation.definition.typeparameters, punctuation.definition.generic, punctuation.definition.table, support.function.double-brace, keyword.operator.logical.continue",
	},
	type_annotation = { "Type annotation", "keyword.operator.type.annotation" },
	interpolation = {
		"Interpolation",
		"punctuation.section.interpolation, punctuation.definition.template-expression, punctuation.section.embedded, punctuation.section.expansion, meta.group.expansion.parameter punctuation.definition.variable, meta.group.expansion.command punctuation.definition.variable - punctuation.definition.variable.job, meta.group.expansion.command punctuation.section.parens",
	},
	regex = {
		"Regex",
		"string.regexp, string.regexp keyword, string.regexp keyword.control, string.regexp keyword.operator, string.regexp keyword.other, string.regexp constant, string.regexp constant.character, string.regexp constant.character.escape, string.regexp constant.other, string.regexp punctuation, string.regexp punctuation.section, string.regexp punctuation.separator",
	},
	regex_delimiter = { "Regex delimiter", "string.regexp punctuation.definition.string" },
	unquoted = { "Unquoted shell word", "source.shell string.unquoted" },
	invalid = { "Invalid", "invalid, invalid.illegal" },
	markup_heading = { "Markup heading", "markup.heading, entity.name.section" },
	markup_bold = { "Markup bold", "markup.bold" },
	markup_italic = { "Markup italic", "markup.italic" },
	markup_link = { "Markup link", "markup.underline.link, string.other.link" },
	markup_code = { "Markup code", "markup.raw, markup.raw.inline, markup.raw.block" },
	markup_list = { "Markup list", "markup.list, punctuation.definition.list_item" },
	markup_quote = { "Markup quote", "markup.quote" },
	diff_inserted = { "Diff inserted", "markup.inserted" },
	diff_deleted = { "Diff deleted", "markup.deleted" },
	diff_changed = { "Diff changed", "markup.changed" },
	diff_header = {
		"Diff header",
		"meta.diff.header, meta.diff.range, meta.diff.index, meta.diff.range entity.name.section",
	},
}

---Settings first, then one style per scope rule in render order.
---@param c table
---@return eggfriedrice.Entry[]
function M.roles(c)
	local _ = c
	return {
		{ "background", "bg" },
		{ "foreground", "fg" },
		{ "caret", "yellow" },
		{ "selection", "selection" },
		{ "line_highlight", "bg_light" },
		{ "gutter", "bg" },
		{ "gutter_foreground", "fg_gutter" },
		{ "find_highlight", "search" },
		{ "find_highlight_foreground", "fg" },
		{ "invisibles", "fg_gutter" },
		{ "comment", { fg = "comment", italic = true } },
		{ "string", { fg = "green" } },
		{ "escape", { fg = "blue" } },
		{ "enum_member", { fg = "red" } },
		{ "keyword", { fg = "blue" } },
		{ "import", { fg = "yellow_bright" } },
		{ "storage", { fg = "yellow_bright" } },
		{ "decorator", { fg = "blue" } },
		{ "function", { fg = "yellow" } },
		{ "type", { fg = "yellow_bright" } },
		{ "module", { fg = "fg" } },
		{ "constant", { fg = "red" } },
		{ "number", { fg = "red" } },
		{ "attribute", { fg = "blue" } },
		{ "variable", { fg = "fg" } },
		{ "property", { fg = "fg" } },
		{ "label", { fg = "blue" } },
		{ "tag", { fg = "red" } },
		{ "operator", { fg = "fg_dark" } },
		{ "keyword_operator", { fg = "blue" } },
		{ "punctuation", { fg = "fg_dark" } },
		{ "type_annotation", { fg = "fg_dark" } },
		{ "interpolation", { fg = "blue" } },
		{ "regex", { fg = "blue" } },
		{ "regex_delimiter", { fg = "fg_dark" } },
		{ "unquoted", { fg = "fg" } },
		{ "invalid", { fg = "red", underline = true } },
		{ "markup_heading", { fg = "yellow", bold = true } },
		{ "markup_bold", { fg = "fg_bright", bold = true } },
		{ "markup_italic", { italic = true } },
		{ "markup_link", { fg = "yellow_bright", underline = true } },
		{ "markup_code", { fg = "yellow_bright" } },
		{ "markup_list", { fg = "blue" } },
		{ "markup_quote", { fg = "comment", italic = true } },
		{ "diff_inserted", { fg = "green" } },
		{ "diff_deleted", { fg = "git_delete" } },
		{ "diff_changed", { fg = "git_change" } },
		{ "diff_header", { fg = "cyan", plain = true } },
	}
end

---snake_case to camelCase, as tmTheme setting keys are spelled.
---@param s string
---@return string
local function camel(s)
	return (s:gsub("_(%l)", string.upper))
end

---One `<dict>` entry of the tmTheme settings array. `colour` turns a
---palette key into the string the file holds.
---@param id string
---@param style table
---@param colour fun(key: string): string
---@return string
local function rule(id, style, colour)
	local pairs_ = {}
	local flags = {}
	for _, flag in ipairs({ "bold", "italic", "underline" }) do
		if style[flag] then
			flags[#flags + 1] = flag
		end
	end
	if #flags > 0 or style.plain then
		-- An empty fontStyle clears a bold or an italic that a broader rule sets.
		pairs_[#pairs_ + 1] = { "fontStyle", table.concat(flags, " ") }
	end
	if style.fg then
		pairs_[#pairs_ + 1] = { "foreground", colour(style.fg) }
	end
	local lines = {
		"\t\t<dict>",
		"\t\t\t<key>name</key>",
		"\t\t\t<string>" .. scopes[id][1] .. "</string>",
		"\t\t\t<key>scope</key>",
		"\t\t\t<string>" .. scopes[id][2] .. "</string>",
		"\t\t\t<key>settings</key>",
		"\t\t\t<dict>",
	}
	for _, kv in ipairs(pairs_) do
		lines[#lines + 1] = "\t\t\t\t<key>" .. kv[1] .. "</key>"
		lines[#lines + 1] = "\t\t\t\t<string>" .. kv[2] .. "</string>"
	end
	lines[#lines + 1] = "\t\t\t</dict>"
	lines[#lines + 1] = "\t\t</dict>"
	return table.concat(lines, "\n")
end

---The whole file: its header, name and uuid, the global settings and one
---rule per style role.
---@param header string
---@param name string
---@param uuid string
---@param global string[] the setting keys of the first dict, in order
---@param colour fun(key: string): string
---@param c table
---@return string
local function theme(header, name, uuid, global, colour, c)
	local extra = require("eggfriedrice.extra")
	local roles = M.roles(c)
	local lines = {}
	for _, key in ipairs(global) do
		lines[#lines + 1] = "\t\t\t\t<key>" .. camel(key) .. "</key>"
		lines[#lines + 1] = "\t\t\t\t<string>" .. colour(extra.role(roles, key)) .. "</string>"
	end
	local rules = {}
	for _, e in ipairs(roles) do
		if extra.is_style(e[2]) then
			rules[#rules + 1] = rule(e[1], e[2], colour)
		end
	end
	return util.template(
		[[
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<!--
${header}
-->
<plist version="1.0">
<dict>
	<key>name</key>
	<string>${name}</string>
	<key>uuid</key>
	<string>${uuid}</string>
	<key>settings</key>
	<array>
		<dict>
			<key>settings</key>
			<dict>
${global}
			</dict>
		</dict>
${rules}
	</array>
</dict>
</plist>
]],
		{
			header = header,
			name = name,
			uuid = uuid,
			global = table.concat(lines, "\n"),
			rules = table.concat(rules, "\n"),
		}
	)
end

---@param c table
---@return string
function M.generate(c)
	local extra = require("eggfriedrice.extra")
	return theme(
		table.concat({
			"  eggfriedrice for bat and Sublime Text",
			"  generated from lua/eggfriedrice/colors.lua by `make extras`; do not edit by hand",
			"  install: copy to ~/.config/bat/themes/, run `bat cache -b`, set BAT_THEME=eggfriedrice",
		}, "\n"),
		"eggfriedrice",
		"df3b6327-0ef5-47aa-9223-0c6eca464ba6",
		settings,
		function(key)
			return extra.hex(c, key)
		end,
		c
	)
end

---The slot of the terminal's 16 colours for a palette key, in bat's ANSI
---encoding: `#RR000000` names slot RR, `#00000001` the terminal's own
---foreground. The text and the punctuation take the terminal's own
---foreground, because no slot holds fg_dark (the 16-colour column of the
---Code board's syntax table).
---@param key string
---@return string
local function ansi(key)
	if key == "fg" or key == "fg_dark" then
		return "#00000001"
	end
	-- roles without a slot take the nearest one: orange the bright rose (its
	-- lightness, and apart from the rose of control keywords), the git roles
	-- their accents
	key = ({ orange = "red_bright", git_delete = "red", git_change = "blue" })[key] or key
	for slot, name in ipairs(require("eggfriedrice.extra.palette").ansi) do
		if name == key then
			return ("#%02X000000"):format(slot - 1)
		end
	end
	error("palette key " .. key .. " has no slot of the 16 colours")
end

---The same rules in the 16 colours of the terminal, so code keeps the
---token colours of the design when the terminal has only its own palette.
---The text and the background stay the terminal's own.
---@param c table
---@return string
function M.generate_ansi(c)
	return theme(
		table.concat({
			"  eggfriedrice for bat and efr in the 16 colours of the terminal",
			"  generated from lua/eggfriedrice/colors.lua by `make extras`; do not edit by hand",
			"  install: copy to ~/.config/bat/themes/, run `bat cache -b`, set BAT_THEME=eggfriedrice-ansi;",
			"  the efr extra names it as code_theme_ansi",
		}, "\n"),
		"eggfriedrice-ansi",
		"191a4265-fe18-41dc-9809-7806e1c2329f",
		{ "background", "foreground" },
		function(key)
			if key == "bg" then
				return "#00000001"
			end
			return ansi(key)
		end,
		c
	)
end

return M
