return {
  {
    "lewis6991/gitsigns.nvim",
    event = "BufReadPost",
    opts  = {
      signs = {
        add = { text = "▎" }, change = { text = "▎" }, delete = { text = "" },
        topdelete = { text = "" }, changedelete = { text = "▎" }, untracked = { text = "▎" },
      },
      on_attach = function(buffer)
        local gs  = package.loaded.gitsigns
        local map = function(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc })
        end
        map("n", "]h", gs.next_hunk,  "次の変更ハンク")
        map("n", "[h", gs.prev_hunk,  "前の変更ハンク")
        map("n", "<leader>gs", gs.stage_hunk,   "ハンクをステージ")
        map("n", "<leader>gr", gs.reset_hunk,   "ハンクをリセット")
        map("n", "<leader>gS", gs.stage_buffer, "バッファ全体をステージ")
        map("n", "<leader>gR", gs.reset_buffer, "バッファ全体をリセット")
        map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "行 blame")
        map("n", "<leader>gB", gs.toggle_current_line_blame, "blame トグル")
        map("n", "<leader>gd", gs.diffthis, "diff 表示")
      end,
    },
  },
  {
    "kdheepak/lazygit.nvim",
    cmd          = "LazyGit",
    keys         = { { "<leader>gg", "<cmd>LazyGit<CR>", desc = "LazyGit" } },
    dependencies = { "nvim-lua/plenary.nvim" },
  },
}
