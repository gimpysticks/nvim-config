return {
  -- Ensure LSP is loaded
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason.nvim",
      "mason-org/mason-lspconfig.nvim",
    },
    config = function()
      -- Setup language servers
      local lspconfig = require("lspconfig")
      
      -- Lua
      lspconfig.lua_ls.setup({})
      
      -- Markdown
      lspconfig.marksman.setup({})
    end,
  },
  
  -- Mason config to auto-install servers
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
        "lua_ls",
        "marksman",
      },
    },
  },
}
