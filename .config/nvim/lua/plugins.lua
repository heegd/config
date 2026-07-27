-- Tree-sitter update hook — must be created BEFORE vim.pack.add()
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "nvim-treesitter" and kind == "update" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

-- Add plugins
vim.pack.add({
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/gbprod/nord.nvim",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/mfussenegger/nvim-lint",
  "https://github.com/lukas-reineke/indent-blankline.nvim",
  "https://github.com/windwp/nvim-autopairs",
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/saghen/blink.cmp",
  {
    src = "https://github.com/saghen/blink.cmp",
    version = vim.version.range("^1"),
  },
  "https://github.com/heegd/read-cmd.nvim",
})

-- Configure plugins
require("plugin_config.nord")
require("plugin_config.nvim-treesitter")
require("plugin_config.nvim-treesitter-textobjects")
require("plugin_config.mason")
require("plugin_config.mason-lspconfig")
require("plugin_config.fzf-lua")
require("plugin_config.oil")
require("plugin_config.conform")
require("plugin_config.nvim-lint")
require("plugin_config.indent-blankline")
require("plugin_config.lualine")
require("plugin_config.blink")
