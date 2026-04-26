return {
  'meinside/gmn.nvim',
  config = function()
    require('gmn').setup({
      -- Uses config.json file with API key from environment variable
      timeout = 30 * 1000,
      model = "gemini-2.5-flash",
      safetyThreshold = "BLOCK_ONLY_HIGH",
      stripOutermostCodeblock = function()
        return vim.bo.filetype ~= "markdown"
      end,
      verbose = false,
    })
  end,
  dependencies = {
    'nvim-lua/plenary.nvim',
  },
}
