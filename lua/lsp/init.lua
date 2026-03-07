-- LSP setup: Mason, nvim-lspconfig, Pyright, keymaps.
-- Ensures Pyright uses the project's .venv (uv) when present.

local function get_capabilities()
  local ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
  if ok and cmp_nvim_lsp.default_capabilities then
    return cmp_nvim_lsp.default_capabilities()
  end
  return vim.lsp.protocol.make_client_capabilities()
end

local function on_attach(_, bufnr)
  local nmap = function(keys, func, desc)
    if desc then
      desc = "LSP: " .. desc
    end
    vim.keymap.set("n", keys, func, { buffer = bufnr, desc = desc })
  end

  nmap("gd", vim.lsp.buf.definition, "Go to definition")
  nmap("gD", vim.lsp.buf.declaration, "Go to declaration")
  nmap("gr", vim.lsp.buf.references, "References")
  nmap("gI", vim.lsp.buf.implementation, "Go to implementation")
  nmap("K", vim.lsp.buf.hover, "Hover documentation")
  nmap("<leader>rn", vim.lsp.buf.rename, "Rename")
  nmap("<leader>ca", vim.lsp.buf.code_action, "Code action")
  nmap("<leader>cf", function()
    vim.lsp.buf.format({ async = true })
  end, "Format")
end

local function pyright_opts()
  -- root_dir makes Pyright use that as workspace; it auto-discovers .venv there (uv convention).
  return {
    capabilities = get_capabilities(),
    on_attach = on_attach,
    root_dir = require("lspconfig").util.root_pattern("pyproject.toml", ".venv", "setup.py", ".git"),
    settings = {
      python = {
        analysis = {
          typeCheckingMode = "basic",
          autoSearchPaths = true,
          useLibraryCodeForTypes = true,
        },
      },
    },
  }
end

local function setup_mason()
  require("mason").setup({
    ui = { border = "rounded" },
  })
  require("mason-lspconfig").setup({
    ensure_installed = { "pyright" },
    automatic_installation = true,
    handlers = {
      pyright = function()
        require("lspconfig").pyright.setup(pyright_opts())
      end,
      function(server_name)
        require("lspconfig")[server_name].setup({
          capabilities = get_capabilities(),
          on_attach = on_attach,
        })
      end,
    },
  })
end

return {
  get_capabilities = get_capabilities,
  on_attach = on_attach,
  pyright_opts = pyright_opts,
  setup = setup_mason,
}
