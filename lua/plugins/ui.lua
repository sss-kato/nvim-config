return {
  {
    "folke/tokyonight.nvim",
    lazy     = false,
    priority = 1000,
    opts = { style = "moon", transparent = false },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd("colorscheme tokyonight")
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme          = "tokyonight",
        component_separators = "|",
        section_separators   = { left = "", right = "" },
        globalstatus   = true,
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "encoding", "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },
  {
    "akinsho/bufferline.nvim",
    event        = "VeryLazy",
    version      = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {
      options = {
        diagnostics            = "nvim_lsp",
        always_show_bufferline = false,
      },
    },
  },
  {
    "lukas-reineke/indent-blankline.nvim",
    event = "BufReadPost",
    main  = "ibl",
    opts  = { indent = { char = "│" }, scope = { enabled = true } },
  },
  { "nvim-tree/nvim-web-devicons", lazy = true },
}
