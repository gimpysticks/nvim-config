return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      markdown = { "prettier" },
      md = { "prettier" },
    },
  },
  -- Add keybinding
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format()
      end,
      desc = "Format buffer",
    },
  },
}
