return {
  {
    "sindrets/diffview.nvim",
    cmd  = { "DiffviewOpen", "DiffviewFileHistory" },
    keys = {
      { "<leader>gv", "<cmd>DiffviewOpen<CR>",                desc = "差分ビュー" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<CR>",       desc = "ファイル履歴" },
      { "<leader>gH", "<cmd>DiffviewFileHistory<CR>",         desc = "全体の履歴" },
    },
    opts = {
      view = {
        default = { layout = "diff2_horizontal" },  -- 横並び
      },
    },
  },
}
