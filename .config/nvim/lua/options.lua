vim.opt.autocomplete = true
vim.opt.clipboard = vim.opt.clipboard + "unnamedplus"
vim.opt.completeopt = { "menu", "menuone", "noselect", "popup" }
vim.opt.confirm = true
vim.opt.cursorline = true
vim.opt.diffopt = vim.opt.diffopt + "algorithm:histogram" + "linematch:60"
vim.opt.expandtab = true
vim.opt.fillchars = "diff: "
vim.opt.grepprg = "rg --vimgrep --no-heading --smart-case --hidden"
vim.opt.ignorecase = true
vim.opt.inccommand = "split"
vim.opt.iskeyword:append("-")
vim.opt.list = true
vim.opt.mouse = "a"
vim.opt.number = true
vim.opt.pumborder = "rounded"
vim.opt.pummaxwidth = 40
vim.opt.shiftwidth = 4
vim.opt.showmatch = true
vim.opt.sidescrolloff = 5
vim.opt.signcolumn = "yes"
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.swapfile = false
vim.opt.tabstop = 4
vim.opt.termguicolors = true
vim.opt.timeout = true
vim.opt.timeoutlen = 500
vim.opt.winborder = "rounded"
vim.opt.wrap = false

-- Diagnostics
local config = {
  virtual_text = false,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "",
      [vim.diagnostic.severity.WARN] = "",
      [vim.diagnostic.severity.HINT] = "",
      [vim.diagnostic.severity.INFO] = "",
    },
  },
  update_in_insert = true,
  underline = false,
  severity_sort = true,
  float = {
    border = "rounded",
    source = true,
  },
}
vim.diagnostic.config(config)

vim.api.nvim_create_autocmd({ "TextYankPost" }, {
  callback = function()
    vim.hl.on_yank({ higroup = "Visual", timeout = 300 })
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
    end
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local bufnr = args.buf
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
    end
    map("n", "gd", vim.lsp.buf.definition, "LSP Go to definition")
    map("n", "gD", vim.lsp.buf.declaration, "LSP Go to declaration")
  end,
})

require("vim._core.ui2").enable()

vim.cmd.packadd("nvim.undotree")
vim.cmd.packadd("nvim.difftool")
