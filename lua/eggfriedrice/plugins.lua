---@module "eggfriedrice.plugins"
---@author eggfriedrice24
---@license MIT

local util = require("eggfriedrice.util")

local M = {}

---Plugin highlight groups.
---@param c table
---@param config eggfriedrice.Config
---@return table<string, vim.api.keyset.highlight>
function M.get(c, config)
	local bg = config.transparent and c.none or c.bg
	local bg_dark = config.transparent and c.none or c.bg_dark
	local bg_light = config.transparent and c.none or c.bg_light

	return {
		-- Telescope
		TelescopeNormal = { fg = c.fg, bg = bg_dark },
		TelescopeBorder = { fg = c.border, bg = bg_dark },
		TelescopePromptNormal = { fg = c.fg, bg = bg_light },
		TelescopePromptBorder = { fg = c.border, bg = bg_light },
		TelescopePromptTitle = { fg = c.bg, bg = c.yellow, bold = true },
		TelescopeResultsTitle = { fg = c.bg, bg = c.cyan },
		TelescopePreviewTitle = { fg = c.bg, bg = c.green },
		TelescopeSelection = { bg = c.selection },
		TelescopeSelectionCaret = { fg = c.yellow },
		TelescopeMatching = { fg = c.yellow, bold = true },
		TelescopePromptPrefix = { fg = c.yellow },

		-- nvim-tree
		NvimTreeNormal = { fg = c.fg, bg = bg_dark },
		NvimTreeNormalNC = { fg = c.fg, bg = bg_dark },
		NvimTreeRootFolder = { fg = c.yellow, bold = true },
		NvimTreeFolderName = { fg = c.yellow },
		NvimTreeFolderIcon = { fg = c.yellow },
		NvimTreeOpenedFolderName = { fg = c.yellow },
		NvimTreeEmptyFolderName = { fg = c.comment },
		NvimTreeIndentMarker = { fg = c.fg_gutter },
		NvimTreeSymlink = { fg = c.cyan },
		NvimTreeSpecialFile = { fg = c.yellow },
		NvimTreeImageFile = { fg = c.fg },
		NvimTreeGitDirty = { fg = c.git_change },
		NvimTreeGitNew = { fg = c.git_add },
		NvimTreeGitDeleted = { fg = c.git_delete },
		NvimTreeGitStaged = { fg = c.green },

		-- neo-tree
		NeoTreeNormal = { fg = c.fg, bg = bg_dark },
		NeoTreeNormalNC = { fg = c.fg, bg = bg_dark },
		NeoTreeDirectoryName = { fg = c.yellow },
		NeoTreeDirectoryIcon = { fg = c.yellow },
		NeoTreeRootName = { fg = c.yellow, bold = true },
		NeoTreeGitAdded = { fg = c.git_add },
		NeoTreeGitModified = { fg = c.git_change },
		NeoTreeGitDeleted = { fg = c.git_delete },
		NeoTreeGitConflict = { fg = c.red, bold = true },
		NeoTreeIndentMarker = { fg = c.fg_gutter },

		-- gitsigns (the *Nr variants default-link to these). Staged hunks fade:
		-- they have been reviewed. The previews use the review view's tints:
		-- a faint wash on the line, the real colour on the words that changed.
		GitSignsAdd = { fg = c.git_add },
		GitSignsChange = { fg = c.git_change },
		GitSignsDelete = { fg = c.git_delete },
		GitSignsUntracked = { fg = c.comment },
		GitSignsStagedAdd = { fg = util.blend(c.git_add, c.bg, 0.45) },
		GitSignsStagedChange = { fg = util.blend(c.git_change, c.bg, 0.45) },
		GitSignsStagedDelete = { fg = util.blend(c.git_delete, c.bg, 0.45) },
		GitSignsStagedChangedelete = { fg = util.blend(c.git_change, c.bg, 0.45) },
		GitSignsStagedTopdelete = { fg = util.blend(c.git_delete, c.bg, 0.45) },
		GitSignsAddLn = { bg = c.diff.line_add },
		GitSignsChangeLn = { bg = c.diff.change },
		GitSignsDeleteLn = { bg = c.diff.line_delete },
		GitSignsAddPreview = { bg = c.diff.line_add },
		GitSignsDeletePreview = { bg = c.diff.line_delete },
		GitSignsAddInline = { bg = c.diff.char_add },
		GitSignsDeleteInline = { bg = c.diff.char_delete },
		GitSignsChangeInline = { bg = c.diff.text },
		GitSignsDeleteLnInline = { bg = c.diff.char_delete },
		GitSignsAddLnInline = { bg = c.diff.char_add },
		GitSignsChangeLnInline = { bg = c.diff.text },
		GitSignsDeleteVirtLn = { bg = c.diff.line_delete },
		GitSignsDeleteVirtLnInLine = { bg = c.diff.char_delete },
		GitSignsCurrentLineBlame = { fg = c.comment, italic = true },

		-- snacks.nvim picker: glass windows with rounded hairline borders, one
		-- yolk chip for the title, yolk for what matched, the selection navy
		-- for the current row, paths as a dim directory and a plain name
		SnacksPicker = { fg = c.fg },
		SnacksTitle = { fg = c.bg_dark, bg = c.yellow, bold = true }, -- every snacks float maps its title here
		SnacksPickerBorder = { fg = c.border },
		SnacksPickerBoxBorder = { fg = c.border },
		SnacksPickerInputBorder = { fg = c.border },
		SnacksPickerListBorder = { fg = c.border },
		SnacksPickerPreviewBorder = { fg = c.border },
		SnacksPickerTitle = { fg = c.bg_dark, bg = c.yellow, bold = true },
		SnacksPickerBoxTitle = { fg = c.bg_dark, bg = c.yellow, bold = true },
		SnacksPickerInputTitle = { fg = c.bg_dark, bg = c.yellow, bold = true },
		SnacksPickerListTitle = { fg = c.bg_dark, bg = c.yellow, bold = true },
		SnacksPickerPreviewTitle = { fg = c.fg_dark },
		SnacksPickerPrompt = { fg = c.yellow, bold = true },
		SnacksPickerInputSearch = { fg = c.fg_bright },
		SnacksPickerTotals = { fg = c.comment },
		SnacksPickerSpinner = { fg = c.yellow },
		SnacksPickerListCursorLine = { bg = c.selection },
		SnacksPickerPreviewCursorLine = { bg = c.bg_light },
		SnacksPickerMatch = { fg = c.yellow, bold = true },
		SnacksPickerSearch = { fg = c.fg, bg = c.search },
		SnacksPickerDir = { fg = c.comment },
		SnacksPickerFile = { fg = c.fg },
		SnacksPickerRow = { fg = c.comment },
		SnacksPickerCol = { fg = c.fg_gutter_ui },
		SnacksPickerDelim = { fg = c.fg_gutter_ui },
		SnacksPickerSelected = { fg = c.yellow },
		SnacksPickerUnselected = { fg = c.fg_gutter },
		SnacksPickerToggle = { fg = c.fg_dark, bg = c.bg_light },
		SnacksPickerGitStatusModified = { fg = c.git_change, bold = true },
		SnacksPickerGitStatusAdded = { fg = c.git_add, bold = true },
		SnacksPickerGitStatusDeleted = { fg = c.git_delete, bold = true },
		SnacksPickerGitStatusUntracked = { fg = c.comment, bold = true },
		SnacksPickerGitStatusUnmerged = { fg = c.error, bold = true },
		SnacksFooterKey = { fg = c.fg_dark },
		SnacksFooterDesc = { fg = c.comment },

		-- snacks.nvim dashboard: the keys are the one yolk, the actions plain
		-- text, icons and the footer recede
		SnacksDashboardHeader = { fg = c.yellow },
		SnacksDashboardTitle = { fg = c.fg_dark },
		SnacksDashboardKey = { fg = c.yellow },
		SnacksDashboardDesc = { fg = c.fg },
		SnacksDashboardIcon = { fg = c.fg_dark },
		SnacksDashboardFile = { fg = c.fg },
		SnacksDashboardDir = { fg = c.comment },
		SnacksDashboardSpecial = { fg = c.fg_dark },
		SnacksDashboardFooter = { fg = c.comment },

		-- codediff.nvim. Its line and word tints come from its own config (set
		-- it to the GitSigns*Preview and *Inline groups above); everything here
		-- it only defines when the theme has not. Changed line numbers carry
		-- git_add and git_delete in place of a sign column.
		CodeDiffFiller = { fg = c.fg_gutter },
		CodeDiffGutterInsertNumber = { fg = c.git_add },
		CodeDiffGutterDeleteNumber = { fg = c.git_delete },
		CodeDiffMoveFrom = { fg = c.blue },
		CodeDiffMoveTo = { fg = c.blue },
		CodeDiffExplorerSelected = { bg = c.selection },
		CodeDiffExplorerTreeGroup = { fg = c.fg_dark, bold = true },
		CodeDiffExplorerStatFiles = { fg = c.fg },
		CodeDiffExplorerStatInsertions = { fg = c.git_add },
		CodeDiffExplorerStatDeletions = { fg = c.git_delete },
		CodeDiffStatusAdded = { fg = c.git_add, bold = true },
		CodeDiffStatusModified = { fg = c.git_change, bold = true },
		CodeDiffStatusDeleted = { fg = c.git_delete, bold = true },
		CodeDiffStatusRenamed = { fg = c.info, bold = true },
		CodeDiffStatusUntracked = { fg = c.comment, bold = true },
		CodeDiffStatusConflict = { fg = c.error, bold = true },
		ExplorerDirectorySmall = { fg = c.comment },

		-- indent-blankline
		IndentBlanklineChar = { fg = c.fg_gutter },
		IndentBlanklineContextChar = { fg = c.scope },
		IndentBlanklineContextStart = { sp = c.scope, underline = true },
		IblIndent = { fg = c.fg_gutter },
		IblScope = { fg = c.scope },

		-- which-key
		WhichKey = { fg = c.yellow },
		WhichKeyGroup = { fg = c.cyan },
		WhichKeyDesc = { fg = c.fg },
		WhichKeySeparator = { fg = c.comment },
		WhichKeyFloat = { bg = bg_dark },
		WhichKeyBorder = { fg = c.border, bg = bg_dark },
		WhichKeyValue = { fg = c.fg_dark },

		-- nvim-cmp (kinds follow the syntax role map)
		CmpItemAbbr = { fg = c.fg },
		CmpItemAbbrDeprecated = { fg = c.comment, strikethrough = true },
		CmpItemAbbrMatch = { fg = c.yellow, bold = true },
		CmpItemAbbrMatchFuzzy = { fg = c.yellow },
		CmpItemMenu = { fg = c.comment },
		CmpItemKindDefault = { fg = c.fg_dark },
		CmpItemKindKeyword = { fg = c.fg_dark },
		CmpItemKindFunction = { fg = c.yellow },
		CmpItemKindMethod = { fg = c.yellow },
		CmpItemKindConstructor = { fg = c.yellow },
		CmpItemKindClass = { fg = c.yellow },
		CmpItemKindInterface = { fg = c.yellow },
		CmpItemKindStruct = { fg = c.yellow },
		CmpItemKindEnum = { fg = c.yellow },
		CmpItemKindModule = { fg = c.fg },
		CmpItemKindTypeParameter = { fg = c.yellow },
		CmpItemKindEnumMember = { fg = c.red },
		CmpItemKindEvent = { fg = c.yellow },
		CmpItemKindFolder = { fg = c.yellow },
		CmpItemKindConstant = { fg = c.red },
		CmpItemKindValue = { fg = c.red },
		CmpItemKindUnit = { fg = c.red },
		CmpItemKindColor = { fg = c.red },
		CmpItemKindOperator = { fg = c.fg_dark },
		CmpItemKindSnippet = { fg = c.green },
		CmpItemKindVariable = { fg = c.fg },
		CmpItemKindReference = { fg = c.fg },
		CmpItemKindProperty = { fg = c.fg },
		CmpItemKindField = { fg = c.fg },
		CmpItemKindText = { fg = c.fg },
		CmpItemKindFile = { fg = c.fg },

		-- lazy.nvim
		LazyH1 = { fg = c.bg, bg = c.yellow, bold = true },
		LazyButton = { fg = c.fg, bg = bg_light },
		LazyButtonActive = { fg = c.bg, bg = c.yellow },
		LazySpecial = { fg = c.yellow },
		LazyProgressDone = { fg = c.green },
		LazyProgressTodo = { fg = c.fg_gutter },

		-- mason.nvim
		MasonNormal = { fg = c.fg, bg = bg_dark },
		MasonHeader = { fg = c.bg, bg = c.yellow, bold = true },
		MasonHeaderSecondary = { fg = c.bg, bg = c.cyan, bold = true },
		MasonHighlight = { fg = c.yellow },
		MasonHighlightBlock = { fg = c.bg, bg = c.green },
		MasonHighlightBlockBold = { fg = c.bg, bg = c.green, bold = true },
		MasonMuted = { fg = c.comment },
		MasonMutedBlock = { fg = c.bg, bg = c.fg_gutter },

		-- bufferline.nvim
		BufferLineFill = { bg = bg_dark },
		BufferLineBackground = { fg = c.comment, bg = bg_dark },
		BufferLineBuffer = { fg = c.comment, bg = bg_dark },
		BufferLineBufferSelected = { fg = c.fg, bg = bg, bold = true },
		BufferLineBufferVisible = { fg = c.fg_dark, bg = bg },
		BufferLineCloseButton = { fg = c.comment, bg = bg_dark },
		BufferLineCloseButtonSelected = { fg = c.red, bg = bg },
		BufferLineCloseButtonVisible = { fg = c.fg_dark, bg = bg },
		BufferLineIndicatorSelected = { fg = c.yellow, bg = bg },
		BufferLineSeparator = { fg = bg_dark, bg = bg_dark },
		BufferLineSeparatorSelected = { fg = bg_dark, bg = bg },
		BufferLineSeparatorVisible = { fg = bg_dark, bg = bg },
		BufferLineTab = { fg = c.comment, bg = bg_dark },
		BufferLineTabSelected = { fg = c.fg, bg = bg },
		BufferLineTabClose = { fg = c.red, bg = bg_dark },
		BufferLineModified = { fg = c.git_change, bg = bg_dark },
		BufferLineModifiedSelected = { fg = c.git_change, bg = bg },
		BufferLineModifiedVisible = { fg = c.git_change, bg = bg },

		-- nvim-notify
		NotifyERRORBorder = { fg = c.error },
		NotifyWARNBorder = { fg = c.warning },
		NotifyINFOBorder = { fg = c.info },
		NotifyDEBUGBorder = { fg = c.comment },
		NotifyTRACEBorder = { fg = c.purple },
		NotifyERRORIcon = { fg = c.error },
		NotifyWARNIcon = { fg = c.warning },
		NotifyINFOIcon = { fg = c.info },
		NotifyDEBUGIcon = { fg = c.comment },
		NotifyTRACEIcon = { fg = c.purple },
		NotifyERRORTitle = { fg = c.error },
		NotifyWARNTitle = { fg = c.warning },
		NotifyINFOTitle = { fg = c.info },
		NotifyDEBUGTitle = { fg = c.comment },
		NotifyTRACETitle = { fg = c.purple },

		-- noice.nvim
		NoiceCmdlinePopup = { fg = c.fg, bg = bg_dark },
		NoiceCmdlinePopupBorder = { fg = c.border },
		NoiceCmdlineIcon = { fg = c.yellow },
		NoiceConfirm = { fg = c.fg, bg = bg_dark },
		NoiceConfirmBorder = { fg = c.border },

		-- flash.nvim
		FlashLabel = { fg = c.bg, bg = c.red, bold = true },
		FlashMatch = { bg = c.search },
		FlashCurrent = { fg = c.bg, bg = c.yellow },

		-- mini.nvim (mode colors match the lualine theme)
		MiniStatuslineDevinfo = { fg = c.fg, bg = bg_light },
		MiniStatuslineFileinfo = { fg = c.fg, bg = bg_light },
		MiniStatuslineFilename = { fg = c.fg_dark, bg = bg_dark },
		MiniStatuslineInactive = { fg = c.comment, bg = bg_dark },
		MiniStatuslineModeNormal = { fg = c.bg, bg = c.yellow, bold = true },
		MiniStatuslineModeInsert = { fg = c.bg, bg = c.green, bold = true },
		MiniStatuslineModeVisual = { fg = c.bg, bg = c.purple, bold = true },
		MiniStatuslineModeReplace = { fg = c.bg, bg = c.red, bold = true },
		MiniStatuslineModeCommand = { fg = c.bg, bg = c.orange, bold = true },
		MiniStatuslineModeOther = { fg = c.bg, bg = c.cyan, bold = true },
		MiniIndentscopeSymbol = { fg = c.scope },
		MiniCursorword = { bg = c.selection },
		MiniCursorwordCurrent = { bg = c.selection },
	}
end

return M
