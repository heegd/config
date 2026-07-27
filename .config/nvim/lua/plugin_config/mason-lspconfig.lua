require("mason-lspconfig").setup({
  ensure_installed = {
    "html",
    "jsonls",
    "lua_ls",
    "marksman",
    "pyright",
    "ruff",
    "ts_ls",
  },
  automatic_enable = true, -- auto-calls vim.lsp.enable() for installed servers
})
