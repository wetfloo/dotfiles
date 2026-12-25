--- @require "lazy"
--- @type LazyPluginSpec
local M = {
	"unblevable/quick-scope",
}

local keys = {
	"f",
	"F",
	"t",
	"T",
}

local function modes(key)
	return { key, mode = { "n", "x", "o" } }
end

M.keys = function()
	local result = {}

	for _, k in ipairs(keys) do
		table.insert(result, modes(k))
	end

	return result
end

function M:init()
	vim.api.nvim_set_hl(
		0,
		"QuickScopePrimary",
		{ fg = "#fa579c", bold = true, underline = false }
	)
	vim.api.nvim_set_hl(
		0,
		"QuickScopeSecondary",
		{ fg = "#add149", bold = true, underline = false }
	)

	vim.g.qs_highlight_on_keys = keys
	vim.g.qs_buftype_blacklist = { "terminal", "nofile" }
	vim.g.qs_filetype_blacklist = { "dashboard", "startify" }
end

return M
