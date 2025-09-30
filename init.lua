-- Disable problematic system ftplugins
vim.g.did_load_filetypes = 1
vim.g.do_filetype_lua = 1
vim.cmd('filetype plugin indent on')

-- Custom safe treesitter setup
local function safe_treesitter_start(bufnr, lang)
  local ok, ts = pcall(require, 'vim.treesitter')
  if not ok then
    return false
  end
  
  local has_parser = pcall(ts.get_parser, bufnr or 0, lang)
  if has_parser then
    pcall(ts.start, bufnr)
    return true
  end
  return false
end

-- Override problematic ftplugins
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "lua", "vim" },
  callback = function()
    local bufnr = vim.api.nvim_get_current_buf()
    local ft = vim.bo[bufnr].filetype
    
    -- Try treesitter first, fallback to syntax
    if not safe_treesitter_start(bufnr, ft) then
      vim.cmd('setlocal syntax=' .. ft)
    end
    
    -- Set up language-specific options
    if ft == 'lua' then
      vim.bo[bufnr].includeexpr = [[v:lua.require'vim._ftplugin.lua'.includeexpr(v:fname)]]
      vim.bo[bufnr].omnifunc = 'v:lua.vim.lua_omnifunc'
    end
  end,
})

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
