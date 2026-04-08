return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = {
      -- Start with a minimal set of parsers
      ensure_installed = {
        "c",
        "lua",
        "vim",
        "vimdoc",
        "query",
      },
      -- Use C compiler instead of tree-sitter CLI
      install = {
        prefer_git = true,
        compilers = { "gcc", "clang" },
      },
      -- Disable highlight until parsers are working
      highlight = {
        enable = false,
        additional_vim_regex_highlighting = true,
      },
      indent = {
        enable = false,
      },
      incremental_selection = {
        enable = false,
      },
    },
    config = function(_, opts)
      -- Force use of C compiler instead of tree-sitter CLI
      require("nvim-treesitter.install").prefer_git = true
      require("nvim-treesitter.install").compilers = { "gcc", "clang" }
      
      -- Only setup configs if module is available
      local ok, configs = pcall(require, "nvim-treesitter.configs")
      if ok then
        configs.setup(opts)
      end
    end,
  },
}
