vim.g.neovide_text_gamma = 0
vim.g.neovide_text_contrast = 0

vim.g.neovide_opacity = 0.935
vim.g.neovide_window_blurred = true

vim.g.neovide_remember_window_size = true

vim.g.neovide_cursor_animation_length = 0
vim.g.neovide_cursor_short_animation_length = 0

vim.g.neovide_position_animation_length = 0
vim.g.neovide_scroll_animation_length = 0

vim.g.neovide_hide_mouse_when_typing = true
vim.g.neovide_message_area_drag_selection = true

vim.g.neovide_remember_window_size = true

vim.g.neovide_input_macos_option_key_is_meta = "only_left"

local modes = { "n", "x", "i", "t", "c" }
local modifier = "C"
if vim.fn.has("mac") == 1 then
	modifier = "D"
end
vim.keymap.set(modes, "<" .. modifier .. "-=>", function()
	vim.g.neovide_scale_factor = (vim.g.neovide_scale_factor or 1.0) + 0.1
end)
vim.keymap.set(modes, "<" .. modifier .. "-->", function()
	vim.g.neovide_scale_factor = (vim.g.neovide_scale_factor or 1.0) - 0.1
end)
vim.keymap.set(modes, "<" .. modifier .. "-0>", function()
	vim.g.neovide_scale_factor = 1.0
end)
