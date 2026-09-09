local function get_agy_bin()
  if vim.fn.executable("agy") == 1 then
    return "agy"
  end
  local fallback = vim.fn.expand("~/.local/bin/agy")
  if vim.fn.executable(fallback) == 1 then
    return fallback
  end
  return "agy"
end

local function open_agy(cmd_args, opts)
  opts = opts or {}
  local bin = get_agy_bin()
  local cmd = { bin }
  if cmd_args then
    for _, arg in ipairs(cmd_args) do
      table.insert(cmd, arg)
    end
  end

  local win_opts = {
    position = "float",
    width = 0.88,
    height = 0.88,
    border = "rounded",
    title = " 󰚩 Antigravity (agy) ",
    title_pos = "center",
  }

  Snacks.terminal(cmd, {
    count = opts.count or 10,
    cwd = opts.cwd or vim.fn.getcwd(),
    win = win_opts,
  })
end

local function get_visual_selection()
  local mode = vim.fn.mode()
  if mode:find("[vV\22]") then
    vim.cmd([[execute "normal! \<ESC>"]])
  end
  local s = vim.fn.getpos("'<")[2]
  local e = vim.fn.getpos("'>")[2]
  if s == 0 or e == 0 or s > e then
    return nil, 0, 0
  end
  local lines = vim.api.nvim_buf_get_lines(0, s - 1, e, false)
  return table.concat(lines, "\n"), s, e
end

return {
  -- Register <leader>a group in which-key
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>a", group = "antigravity", icon = "󰚩 " },
      },
    },
  },

  -- Antigravity integration using Snacks.terminal
  {
    "folke/snacks.nvim",
    init = function()
      -- Define user commands
      vim.api.nvim_create_user_command("Antigravity", function(opts)
        if opts.args and #opts.args > 0 then
          open_agy({ "-i", opts.args }, { count = 12 })
        else
          open_agy(nil, { count = 10 })
        end
      end, { nargs = "*", desc = "Toggle or prompt Antigravity CLI session" })

      vim.api.nvim_create_user_command("AntigravityContinue", function()
        open_agy({ "-c" }, { count = 11 })
      end, { desc = "Resume last Antigravity conversation" })
    end,
    keys = {
      -- Toggle main persistent Antigravity session
      {
        "<leader>aa",
        function()
          open_agy(nil, { count = 10 })
        end,
        desc = "Toggle Antigravity CLI",
      },
      {
        "<leader>ag",
        function()
          open_agy(nil, { count = 10 })
        end,
        desc = "Toggle Antigravity CLI (alias)",
      },

      -- Continue previous session
      {
        "<leader>ac",
        function()
          open_agy({ "-c" }, { count = 11 })
        end,
        desc = "Resume Last Session (agy -c)",
      },

      -- Prompt Antigravity interactively
      {
        "<leader>ap",
        function()
          vim.ui.input({ prompt = "Antigravity prompt: " }, function(input)
            if input and #vim.trim(input) > 0 then
              open_agy({ "-i", input }, { count = 12 })
            end
          end)
        end,
        desc = "Prompt Antigravity",
      },

      -- Send current buffer file to Antigravity
      {
        "<leader>af",
        function()
          local file = vim.fn.expand("%:.")
          if file == "" then
            vim.notify("No file in current buffer", vim.log.levels.WARN, { title = "Antigravity" })
            return
          end
          local default_prompt = "Review and inspect file: " .. file
          vim.ui.input({ prompt = "Task for " .. file .. ": ", default = default_prompt }, function(input)
            if input and #vim.trim(input) > 0 then
              local prompt = string.format("Context file: `%s`\nTask: %s", file, input)
              open_agy({ "-i", prompt }, { count = 13 })
            end
          end)
        end,
        desc = "Send Current File to Antigravity",
      },

      -- Send visual selection to Antigravity
      {
        "<leader>as",
        function()
          local snippet, s, e = get_visual_selection()
          if not snippet or #vim.trim(snippet) == 0 then
            vim.notify("No selection found", vim.log.levels.WARN, { title = "Antigravity" })
            return
          end
          local file = vim.fn.expand("%:.")
          local ft = vim.bo.filetype
          local default_prompt = "Refactor and explain this code snippet"
          vim.ui.input({
            prompt = string.format("Task for selection (L%d-L%d): ", s, e),
            default = default_prompt,
          }, function(input)
            if input and #vim.trim(input) > 0 then
              local prompt = string.format(
                "In file `%s` (lines %d-%d):\n```%s\n%s\n```\nTask: %s",
                file ~= "" and file or "unnamed",
                s,
                e,
                ft,
                snippet,
                input
              )
              open_agy({ "-i", prompt }, { count = 14 })
            end
          end)
        end,
        mode = "v",
        desc = "Send Selection to Antigravity",
      },

      -- Review git changes via LazyGit
      {
        "<leader>ar",
        "<cmd>LazyGit<cr>",
        desc = "Review Changes in LazyGit",
      },
    },
  },
}
