-- Fix for vimwiki delete_link function
-- This overrides the default delete behavior to properly check return values

vim.api.nvim_create_autocmd("FileType", {
  pattern = "vimwiki",
  callback = function()
    -- Override the VimwikiDeleteFile command with a better implementation
    vim.api.nvim_buf_create_user_command(0, "VimwikiDeleteFile", function()
      -- Get current file path
      local fname = vim.fn.expand('%:p')
      local display_name = vim.fn.expand('%')
      
      -- Check if file exists
      if vim.fn.filereadable(fname) == 0 then
        vim.api.nvim_err_writeln('File does not exist: ' .. display_name)
        return
      end
      
      -- Ask for confirmation
      local response = vim.fn.input('Delete "' .. display_name .. '" [y]es/[N]o? ')
      print('') -- Clear the command line
      
      if not response:match('^[yY]') then
        print('Deletion cancelled')
        return
      end
      
      -- Try to delete the file
      local result = vim.fn.delete(fname)
      
      if result ~= 0 then
        vim.api.nvim_err_writeln('Cannot delete "' .. display_name .. '"! (error code: ' .. result .. ')')
        return
      end
      
      print('Deleted: ' .. display_name)
      
      -- Go back to previous location
      vim.cmd('silent! VimwikiGoBackLink')
      
      -- Delete the buffer
      vim.cmd('bdelete! ' .. vim.fn.fnameescape(fname))
      
      -- Refresh current buffer if we're in a wiki file
      if vim.fn.expand('%:p') ~= '' then
        vim.cmd('edit')
      end
    end, {
      desc = "Delete current vimwiki file (fixed version)"
    })
  end,
})
