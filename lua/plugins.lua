-- ~/.config/nvim/lua/plugins.lua

require("lazy").setup({
  -- Existing
  {
    dir = vim.fn.expand("~/dev/Azure/much-ADO-about-nvim"),
    name = "ado.nvim",
    config = function()
      local ado = require("much-ADO-about-nvim")
      if ado and ado.setup then
        ado.setup({})
      end
    end,
  },

  -- LSP
  "neovim/nvim-lspconfig",
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      require("lsp").setup()
    end,
  },
  "williamboman/mason-lspconfig.nvim",

  -- Completion
  "hrsh7th/cmp-nvim-lsp",
  "L3MON4D3/LuaSnip",
  {
    "hrsh7th/nvim-cmp",
    dependencies = { "hrsh7th/cmp-nvim-lsp", "hrsh7th/cmp-buffer", "hrsh7th/cmp-path", "saadparwaiz1/cmp_luasnip" },
    config = function()
      require("cmp_config")
    end,
  },
  "hrsh7th/cmp-buffer",
  "hrsh7th/cmp-path",
  "saadparwaiz1/cmp_luasnip",

  -- Format on save (Ruff: format + import sort)
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    config = function()
      require("conform").setup({
        formatters_by_ft = {
          python = { "ruff_fix", "ruff_format" },
        },
        format_on_save = {
          lsp_fallback = true,
          async = false,
          timeout_ms = 500,
        },
      })
    end,
  },
})

