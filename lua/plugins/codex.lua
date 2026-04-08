return {
  {
    "kkrampis/codex.nvim",
    lazy = true,
    cmd = { "Codex", "CodexToggle" },
    keys = {
      {
        "<leader>cc",
        function() require("codex").toggle() end,
        desc = "Toggle Codex popup or panel",
        mode = { "n", "t" },
      },
    },
    opts = {
      autoinstall = true,  -- automatically install CLI if missing
      panel = false,
      width = 0.8,
      height = 0.8,
      border = "rounded",
    },
  },
}
