-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Always start in normal mode when opening files from the dashboard
vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    vim.schedule(function()
      if vim.fn.mode() == "i" and vim.bo.buftype == "" and vim.fn.expand("%") == "" then
        vim.cmd("stopinsert")
      end
    end)
  end,
})

-- Auto-reload buffers when modified externally (e.g. by Antigravity)
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  group = vim.api.nvim_create_augroup("antigravity_autoread", { clear = true }),
  desc = "Reload buffer if changed on disk by Antigravity or external tools",
  callback = function()
    if vim.fn.mode() ~= "c" and vim.fn.getcmdpos() == 0 then
      vim.cmd("checktime")
    end
  end,
})

