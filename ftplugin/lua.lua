-- Safe lua.lua ftplugin replacement
-- This runs BEFORE the built-in ftplugin and prevents it from loading

-- Safely try to start treesitter only if parser is available
local ok, _ = pcall(function()
  local ts = require('vim.treesitter')
  local parser = ts.get_parser(0, 'lua')
  if parser then
    ts.start()
    -- Only set foldexpr if treesitter is working
    vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
  else
    -- Fallback to traditional syntax highlighting
    vim.cmd('setlocal syntax=lua')
  end
end)

if not ok then
  -- If treesitter fails entirely, use traditional syntax
  vim.cmd('setlocal syntax=lua')
end

-- Set up other options from the original ftplugin
vim.bo.includeexpr = [[v:lua.require'vim._ftplugin.lua'.includeexpr(v:fname)]]
vim.bo.omnifunc = 'v:lua.vim.lua_omnifunc'

vim.b.undo_ftplugin = (vim.b.undo_ftplugin or '')
  .. '\n call v:lua.vim.treesitter.stop()'
  .. '\n setl omnifunc< foldexpr< includeexpr< syntax<'

-- Prevent the default lua.lua ftplugin from loading
vim.b.did_ftplugin = 1