return {
  {
    "nvim-telescope/telescope.nvim",
    cmd          = "Telescope",
    version      = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    opts = {
      defaults = {
        prompt_prefix   = "  ",
        selection_caret = " ",
        mappings = {
          i = {
            ["<C-j>"] = "move_selection_next",
            ["<C-k>"] = "move_selection_previous",
          },
        },
      },
    },
    config = function(_, opts)
      local telescope = require("telescope")
      telescope.setup(opts)
      telescope.load_extension("fzf")
    end,
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts  = { plugins = { spelling = true } },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)
      wk.register({
        ["<leader>f"] = { name = "+find" },
        ["<leader>g"] = { name = "+git" },
        ["<leader>l"] = { name = "+lsp" },
        ["<leader>b"] = { name = "+buffer" },
      })
    end,
  },
  { "numToStr/Comment.nvim",          event = "BufReadPost", opts = {} },
  { "windwp/nvim-autopairs",          event = "InsertEnter", opts = { check_ts = true } },
  { "HiPhish/rainbow-delimiters.nvim", event = "BufReadPost" },
  { "lewis6991/satellite.nvim",        event = "BufReadPost", opts = {} },
  { "folke/todo-comments.nvim",        event = "BufReadPost", dependencies = "nvim-lua/plenary.nvim", opts = {} },
}
