return {
  "kdheepak/lazygit.nvim",
  -- Set this to ensure the plugin is loaded when the command is run
  cmd = {
    "LazyGit",
    "LazyGitConfig",
    "LazyGitCurrentFile",
    "LazyGitFilter",
    "LazyGitFilterCurrentFile",
  },
  -- 'nvim-lua/plenary.nvim' is a required dependency for the plugin
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  -- Define the keybinding to launch LazyGit
  keys = {
    {
      "<leader>lg",
      "<cmd>LazyGit<cr>",
      desc = "Open LazyGit",
    },
  },
}