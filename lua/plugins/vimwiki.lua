return {
  {
    "vimwiki/vimwiki",
  lazy = false, -- Load immediately, don't lazy load
  init = function()
    -- Configure vimwiki before the plugin loads
    vim.g.vimwiki_list = {
      {
        path = '/home/sticks/zets/',
        syntax = 'markdown',
        ext = '.md',
        index = 'index',
        path_html = '/home/sticks/zets/html/',
        custom_wiki2html = '',
        html_filename_parameterization = 1,
        template_path = '/home/sticks/zets/templates/',
        template_default = 'default',
        template_ext = '.html'
      }
    }
    
    -- Don't treat all .md files as vimwiki files
    vim.g.vimwiki_global_ext = 0
    
    -- Use markdown syntax
    vim.g.vimwiki_markdown_link_ext = 1
    
    -- Set folding method
    vim.g.vimwiki_folding = 'expr'
    
    -- Enable table mappings
    vim.g.vimwiki_table_mappings = 1
    
    -- Diary months configuration removed temporarily due to format issues
    -- vim.g.vimwiki_diary_months = { ... }
  end,
  config = function()
    -- Set up key mappings after plugin loads
    local map = vim.keymap.set
    map("n", "<leader>ww", "<cmd>VimwikiIndex<cr>", { desc = "Open vimwiki index" })
    map("n", "<leader>wt", "<cmd>VimwikiTabIndex<cr>", { desc = "Open vimwiki index in new tab" })
    map("n", "<leader>ws", "<cmd>VimwikiUISelect<cr>", { desc = "Select vimwiki" })
    map("n", "<leader>wi", "<cmd>VimwikiDiaryIndex<cr>", { desc = "Open vimwiki diary index" })
    map("n", "<leader>w<leader>w", "<cmd>VimwikiMakeDiaryNote<cr>", { desc = "Create diary note for today" })
    map("n", "<leader>w<leader>t", "<cmd>VimwikiTabMakeDiaryNote<cr>", { desc = "Create diary note in new tab" })
    map("n", "<leader>wgl", "<cmd>VimwikiGenerateLinks<cr>", { desc = "Generate wiki links" })
  end,
  },
}
