return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = "BufReadPost",
    config = function()
      require("nvim-treesitter").setup({
        ensure_installed = {
          -- Neovim 設定
          "lua", "vim", "vimdoc",
          -- PHP / Laravel
          "php", "phpdoc",
          -- TypeScript / JavaScript / Next.js
          "typescript", "javascript", "tsx", "jsdoc",
          -- Web
          "html", "css",
          -- データ形式
          "json", "yaml", "toml",
          -- インフラ
          "bash", "dockerfile", "terraform", "hcl",
          -- Go
          "go", "gomod", "gosum",
          -- その他
          "markdown", "markdown_inline", "sql", "regex",
          "gitcommit", "gitignore", "diff",
        },
        auto_install = true,
      })
    end,
  },
}
