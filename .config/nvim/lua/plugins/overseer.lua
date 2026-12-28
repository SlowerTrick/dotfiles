local function attach_output_close_keymaps(buf)
  if not buf or not vim.api.nvim_buf_is_valid(buf) then
    return
  end

  local function close_win()
    if vim.api.nvim_win_is_valid(0) then
      vim.api.nvim_win_close(0, false)
    end
  end

  vim.keymap.set("n", "q", close_win, { buffer = buf, silent = true, desc = "Close Overseer output" })
  vim.keymap.set("n", "<Esc>", close_win, { buffer = buf, silent = true, desc = "Close Overseer output" })
  vim.keymap.set("t", "<Esc>", function()
    vim.cmd("stopinsert")
    close_win()
  end, { buffer = buf, silent = true, desc = "Close Overseer output" })
end

return {
  {
    "stevearc/overseer.nvim",
    cmd = {
      "OverseerOpen",
      "OverseerClose",
      "OverseerToggle",
      "OverseerRun",
      "OverseerShell",
      "OverseerTaskAction",
    },
    opts = {
      templates = { "builtin", "user.run_script" },
      task_list = {
        direction = "bottom",
        min_height = 12,
        max_height = 20,
        keymaps = {
          ["q"] = { "<cmd>close<cr>", desc = "Close task list" },
          ["<Esc>"] = { "<cmd>close<cr>", desc = "Close task list" },
        },
      },
      task_win = {
        padding = 2,
        border = "rounded",
        win_opts = {
          winblend = 0,
        },
      },
    },
    config = function(_, opts)
      require("overseer").setup(opts)

      local group = vim.api.nvim_create_augroup("OverseerQuickClose", { clear = true })
      vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter" }, {
        group = group,
        callback = function(ev)
          if vim.bo[ev.buf].filetype == "OverseerOutput" or vim.b[ev.buf].overseer_task ~= nil then
            attach_output_close_keymaps(ev.buf)
          end
        end,
      })
    end,
    keys = {
      {
        "<leader>or",
        function()
          vim.cmd("write")
          local overseer = require("overseer")
          local run = overseer.run_task or overseer.run_template
          run({ name = "Run current file" })
        end,
        desc = "Run current file",
      },
      { "<leader>oo", "<cmd>OverseerRun<cr>", desc = "Run task" },
      { "<leader>ow", "<cmd>OverseerToggle<cr>", desc = "Task list" },
      { "<leader>ot", "<cmd>OverseerTaskAction<cr>", desc = "Task action" },
      { "<leader>os", "<cmd>OverseerShell<cr>", desc = "Run shell command" },
    },
  },
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>o", group = "overseer" },
      },
    },
  },
}
