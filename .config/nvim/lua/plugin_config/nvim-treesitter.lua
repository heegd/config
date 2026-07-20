local ts = require("nvim-treesitter")

local langs = {
  "c",
  "dart",
  "html",
  "lua",
  "markdown",
  "markdown_inline",
  "python",
  "query",
  "sql",
  "typescript",
  "vim",
  "vimdoc",
  "yaml",
}

-- Install missing parsers (only installs what's missing)
ts.install(langs)

-- Folding from treesitter
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
