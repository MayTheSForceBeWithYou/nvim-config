-- Basic sanity defaults
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.number = true
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.termguicolors = false

vim.keymap.set("n", "<leader>e", vim.cmd.Ex )
vim.keymap.set("n", "<C-l>", ":bnext<CR>" )
vim.keymap.set("n", "<C-h>", ":bprevious<CR>" )
vim.keymap.set('n', '<leader>b', ':ls<CR>:buffer ')
vim.keymap.set('n', '<leader>d', ':ls<CR>:bd ')

vim.keymap.set("n", "<leader>r", function()
	vim.cmd("w")
	vim.cmd("split | terminal lua " .. vim.fn.expand("%:p"))
end, { desc = "Run current Lua file" })

