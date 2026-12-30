local function toggle(cmd)
  return function()
    if require("diffview.lib").get_current_view() then
      vim.cmd("DiffviewClose")
    else
      vim.cmd(cmd)
    end
  end
end

return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewFileHistory" },
  opts = function()
    local actions = require("diffview.actions")
    local commit_navigation = {
      { "n", "]C", actions.select_next_commit, { desc = "Next commit" } },
      { "n", "[C", actions.select_prev_commit, { desc = "Previous commit" } },
    }
    local committing = {
      { "n", "cc", "<cmd>tab Git commit<cr>", { desc = "Commit staged" } },
      { "n", "ca", "<cmd>tab Git commit --amend<cr>", { desc = "Amend last commit" } },
    }
    return {
      file_panel = {
        win_config = { position = "bottom", height = 10 },
      },
      file_history_panel = {
        win_config = { position = "bottom", height = 10 },
      },
      hooks = {
        diff_buf_win_enter = function(_, winid)
          vim.wo[winid].wrap = false
        end,
      },
      keymaps = {
        view = commit_navigation,
        file_history_panel = commit_navigation,
        file_panel = committing,
      },
    }
  end,
  keys = {
    { "<leader>gv", toggle("DiffviewOpen origin/main...HEAD --imply-local"), desc = "Diffview branch vs main" },
    { "<leader>gV", toggle("DiffviewOpen"), desc = "Diffview uncommitted" },
    { "<leader>gH", toggle("DiffviewFileHistory --range=origin/main..HEAD"), desc = "Diffview branch commits" },
    { "<leader>gF","<cmd>DiffviewFileHistory %<cr>", desc = "Diffview file history" },
  },
}
