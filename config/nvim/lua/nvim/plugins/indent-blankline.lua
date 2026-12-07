--- @require "lazy"
--- @type LazyPluginSpec
local M = {
	"lukas-reineke/indent-blankline.nvim",
}

M.event = "BufEnter"

M.main = "ibl"

---@module "ibl"
---@type ibl.config
M.opts = {
	indent = {
		char = "┊",
		tab_char = "│",
	},
	scope = {
		show_start = false,
		show_end = false,
		include = {
			node_type = {
				lua = { "table_constructor" },
			},
		},
	},
	exclude = {
		filetypes = {
			"lspinfo",
			"packer",
			"checkhealth",
			"help",
			"man",
			"gitcommit",
			"TelescopePrompt",
			"TelescopeResults",
			"oil",
			"fugitive",
			"fugitiveblame",
			"text",
			"diff",
		},
	},
}

function M:config(opts)
	require("ibl").setup(opts)

	local hooks = require("ibl.hooks")
	hooks.register(hooks.type.SKIP_LINE, function(_, _, _, line)
		return line == ""
	end)
end

return M
