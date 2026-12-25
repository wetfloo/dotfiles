--- @require "lazy"
--- @type LazyPluginSpec
local M = {
	"junegunn/fzf",
}

function M:build()
	vim.fn["fzf#install"]()
end

return M
