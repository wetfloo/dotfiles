--- @require "lazy"
--- @type LazyPluginSpec
local M = {
	"j-hui/fidget.nvim",
}

M.tag = "v2.0.0"

M.event = "LspAttach"

M.opts = {
	notification = {
		window = {
			-- Needed so that fidget text doesn't get
			-- highlighted by lackluster as normal comments.
			normal_hl = "SpecialComment",
			winblend = 0,
		},
		view = {
			-- Needed so that fidget text doesn't get
			-- highlighted by lackluster as normal comments.
			group_separator_hl = "SpecialComment",
		},
	},
	progress = {
		suppress_on_insert = true,
		display = {
			render_limit = 3,
		},
	},
}

return M
