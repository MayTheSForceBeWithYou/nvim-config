-- ~/.config/nvim/lua/plugins.lua

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- Example: your local ADO plugin (adjust the path)
  {
    dir = "~/dev/Azure/ado-vim-plugin",
    name = "ado.nvim",
    config = function()
      require("ado").setup({})
    end,
  },
})

