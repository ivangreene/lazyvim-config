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
  keys = {
    { "<leader>gv", toggle("DiffviewOpen origin/main...HEAD --imply-local"), desc = "Diffview branch vs main" },
    { "<leader>gV", toggle("DiffviewOpen"), desc = "Diffview uncommitted" },
    { "<leader>gF", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview file history" },
  },
}
