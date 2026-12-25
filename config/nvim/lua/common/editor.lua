-- Must happen before plugins are required (otherwise wrong leader will be used)

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Keymaps for better default experience
-- See `:help vim.keymap.set()`

vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

-- Set highlight on search

vim.o.hlsearch = false
vim.o.incsearch = true

-- Save undo history

vim.o.undofile = true

-- Case insensitive searching UNLESS /C or capital in search

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.timeout = true
vim.o.timeoutlen = 1000

-- Make visual line indentation less painful

vim.keymap.set("x", "<", "<gv", { desc = "Indent right" })
vim.keymap.set("x", ">", ">gv", { desc = "Indent left" })

-- Yank/delete/change to the start of the line

vim.keymap.set(
	"n",
	"<leader>Y",
	"y0`]",
	{ desc = "Yank to the start of the line" }
)
vim.keymap.set(
	"n",
	"<leader>C",
	"c0",
	{ desc = "Change to the start of the line" }
)
vim.keymap.set(
	"n",
	"<leader>D",
	"d0",
	{ desc = "Delete to the start of the line" }
)

-- Plus register made convenient

vim.keymap.set(
	{ "n", "x" },
	"<leader>y",
	"\"+y",
	{ desc = "Yank to + register" }
)
vim.keymap.set(
	{ "n", "x" },
	"<leader>d",
	"\"+d",
	{ desc = "Delete to + register" }
)
vim.keymap.set(
	{ "n", "x" },
	"<leader>p",
	"\"+p",
	{ desc = "Paste from + register" }
)

-- Paste over the text without losing current unnamed register

vim.keymap.set("x", "p", "\"_dp")
vim.keymap.set("x", "P", "\"_dP")

vim.keymap.set(
	"",
	"<leader>l",
	function()
		local ns = vim.api.nvim_create_namespace("nvim.multicursor")
		vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
	end,
	{ desc = "Toggle multicursor", remap = false }
)

if not vim.g.neovide then
	vim.opt.guifont =
		"IoskeleyMonoTerm NF,IoskeleyMonoTerm Nerd Font,Iosevka Term,Iosevka Fixed,Iosevka,monospace"
end

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.hl_op({ timeout = 400 })
	end,
	pattern = "*",
})

vim.api.nvim_create_user_command("LineEndCleanup", [[%s/\s\+$//e]], {
	nargs = 0,
	desc = "Remove trailing whitespace",
})

vim.api.nvim_create_autocmd("BufEnter", {
	callback = function()
		vim.opt.formatoptions:remove({ "c", "r", "o" })
	end,
	desc = "Disable New Line Comment",
})

vim.api.nvim_create_autocmd("ModeChanged", {
	group = vim.api.nvim_create_augroup("InsertModeEvents", { clear = true }),
	callback = function()
		local was_insert = vim.v.event.old_mode:sub(1, 1) == "i"
		local is_insert = vim.v.event.new_mode:sub(1, 1) == "i"

		if was_insert ~= is_insert then
			vim.api.nvim_exec_autocmds("User", {
				pattern = is_insert and "InsertModeEnter" or "InsertModeLeave",
				modeline = false,
			})
		end
	end,
})

local trailing_whitespace =
	vim.api.nvim_create_augroup("TrailingWhitespace", { clear = true })

local hl_trailing_exclude_filetypes = {
	diff = true,
	fugitive = true,
	fugitiveblame = true,
	git = true,
	oil = true,
}
local function hl_trailing_whitespace(is_insert, _)
	if
		is_insert
		or hl_trailing_exclude_filetypes[vim.bo.filetype]
		or vim.bo.buftype ~= ""
		or vim.api.nvim_win_get_config(0).relative ~= ""
	then
		if vim.w.trailing_whitespace_match ~= nil then
			vim.fn.matchdelete(vim.w.trailing_whitespace_match)
			vim.w.trailing_whitespace_match = nil
		end
		return
	end

	vim.w.trailing_whitespace_match = vim.w.trailing_whitespace_match
		or vim.fn.matchadd("TrailingWhitespace", [[\s\+$]])
end

vim.api.nvim_create_autocmd("User", {
	group = trailing_whitespace,
	pattern = "InsertModeEnter",
	callback = function()
		hl_trailing_whitespace(true)
	end,
})

vim.api.nvim_create_autocmd("User", {
	group = trailing_whitespace,
	pattern = "InsertModeLeave",
	callback = function()
		hl_trailing_whitespace(false)
	end,
})

vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter", "FileType" }, {
	group = trailing_whitespace,
	callback = function()
		hl_trailing_whitespace(false)
	end,
})
