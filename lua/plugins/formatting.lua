return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd   = "ConformInfo",
    keys  = {
      { "<leader>lf", function() require("conform").format({ async = true }) end, desc = "フォーマット" },
    },
    opts = {
      formatters_by_ft = {
        -- PHP: Laravel Pint（プロジェクトになければ php-cs-fixer）
        php = { "pint", "php_cs_fixer", stop_after_first = true },
        -- JS/TS/Next.js: Prettier
        javascript      = { "prettier" },
        javascriptreact = { "prettier" },
        typescript      = { "prettier" },
        typescriptreact = { "prettier" },
        json            = { "prettier" },
        css             = { "prettier" },
        html            = { "prettier" },
        markdown        = { "prettier" },
        yaml            = { "prettier" },
        -- Terraform
        terraform        = { "terraform_fmt" },
        ["terraform-vars"] = { "terraform_fmt" },
        hcl              = { "terraform_fmt" },
      },
      -- 保存時に自動フォーマット
      format_on_save = {
        timeout_ms = 3000,
        lsp_format = "fallback",  -- フォーマッターがなければ LSP にフォールバック
      },
    },
  },
  -- Mason でフォーマッター・リンターもインストール管理
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    cmd          = "MasonToolsInstall",
    event        = "VeryLazy",
    opts = {
      ensure_installed = {
        -- フォーマッター
        "prettier",
        "php-cs-fixer",
        -- リンター
        "phpstan",
        "eslint_d",
      },
    },
  },
}
