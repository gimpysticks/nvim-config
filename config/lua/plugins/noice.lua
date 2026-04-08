return {
  "folke/noice.nvim",
  enabled = true,
  opts = {
    cmdline = {
      view = "cmdline",
      position = "bottom",
    },
    -- Disable notifications since we're using snacks.nvim notifier
    notify = {
      enabled = false,
    },
    messages = {
      enabled = false,
    },
  },
}

