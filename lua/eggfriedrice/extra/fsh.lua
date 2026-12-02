---@module "eggfriedrice.extra.fsh"
---@license MIT

local util = require("eggfriedrice.util")

local M = {}

---@param c table
---@return string
function M.generate(c)
	-- Keys and sections mirror fast-syntax-highlighting's themes/default.ini.
	-- Brackets stay muted like editor punctuation instead of rainbowed; the
	-- roles follow the editor: commands yolk, control words blue, numbers rose,
	-- strings green, variables and options plain text.
	return require("eggfriedrice.extra").header("fsh")
		.. util.template(
			[[
[base]
default          = ${fg}
unknown-token    = ${error},bold,underline
commandseparator = ${fg_dark}
redirection      = ${fg_dark}
here-string-tri  = ${fg_dark}
here-string-text = ${green}
here-string-var  = ${blue}
exec-descriptor  = ${fg_dark}
comment          = ${comment}
correct-subtle   = ${green}
incorrect-subtle = ${red}
subtle-separator = ${comment}
subtle-bg        = bg:${bg_light}
secondary        = free
recursive-base   = none

[command-point]
reserved-word     = ${blue}
subcommand        = ${yellow}
alias             = ${yellow}
suffix-alias      = ${yellow}
global-alias      = ${yellow}
builtin           = ${yellow}
function          = ${yellow}
command           = ${yellow}
precommand        = ${yellow}
hashed-command    = ${yellow}
single-sq-bracket = ${fg_dark}
double-sq-bracket = ${fg_dark}
double-paren      = ${fg_dark}

[paths]
path          = ${fg},underline
pathseparator =
path-to-dir   = ${fg},underline
globbing      = ${blue}
globbing-ext  = ${blue}

[brackets]
paired-bracket  = bg:${selection}
bracket-level-1 = ${fg_dark}
bracket-level-2 = ${fg_dark}
bracket-level-3 = ${fg_dark}

[arguments]
single-hyphen-option   = ${fg}
double-hyphen-option   = ${fg}
back-quoted-argument   = ${blue}
single-quoted-argument = ${green}
double-quoted-argument = ${green}
dollar-quoted-argument = ${green}
optarg-string          = ${green}
optarg-number          = ${red}

[in-string]
back-dollar-quoted-argument           = ${blue}
back-or-dollar-double-quoted-argument = ${blue}

[other]
variable             = ${fg}
assign               = ${fg_dark}
assign-array-bracket = ${fg_dark}
history-expansion    = ${blue}

[math]
mathvar = ${fg}
mathnum = ${red}
matherr = ${error},bold

[for-loop]
forvar  = ${fg}
fornum  = ${red}
foroper = ${fg_dark}
forsep  = ${fg_dark}

[case]
case-input       = ${green}
case-parentheses = ${fg_dark}
case-condition   = ${fg}
]],
			c
		)
end

return M
