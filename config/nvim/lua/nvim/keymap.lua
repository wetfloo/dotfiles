local M = {}

local record_meta = {
	map = function(self, action, opts)
		local merged_opts = vim.tbl_deep_extend("keep", opts or {}, { desc = self.desc })
		vim.keymap.set(self.mode, self.keys, action, merged_opts)
	end,
}

M.lsp = {
	format = { mode = "n", keys = "<leader>sf", desc = "Format current buffer" },
	-- just using workspace symbols doesn't work with some lsps (pyright, gopls)
}

M.ftplugin = {
	validate = { mode = { "n", "x" }, keys = "<leader>sv", desc = "Validate buffer/selection" },
}

for _, group in pairs(M) do
	for _, tbl in pairs(group) do
		setmetatable(tbl, { __index = record_meta })
	end
end

--- Disables all kinds of dependant keybinds.
M.noopify = function()
	for _, group in pairs(M) do
		if type(group) == "table" then
			for _, tbl in pairs(group) do
				vim.keymap.set(tbl.mode, tbl.keys, "<Nop>", { desc = tbl.desc .. "(disabled)" })
			end
		end
	end
end

return M
