return {
  {
    "williamboman/mason.nvim",
    cmd  = "Mason",
    opts = { ui = { border = "rounded" } },
  },
  {
    "williamboman/mason-lspconfig.nvim",
    event        = "BufReadPre",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        -- PHP / Laravel
        "intelephense",
        -- TypeScript / JavaScript / Next.js
        "ts_ls",
        "eslint",
        "tailwindcss",
        -- Terraform
        "terraformls",
        "tflint",
        -- YAML (GitHub Actions)
        "yamlls",
        -- 汎用
        "lua_ls",
        "jsonls",
        "bashls",
        "dockerls",
        "gopls",
        "html",
        "cssls",
      },
      automatic_installation = true,
    },
  },
  {
    "neovim/nvim-lspconfig",
    event        = "BufReadPre",
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      -- PHP / Laravel
      vim.lsp.config("intelephense", {
        settings = {
          intelephense = {
            files = {
              maxSize = 5000000,
            },
            environment = {
              phpVersion = "8.2",
            },
            -- Laravel のファサード・ヘルパーを認識させる
            stubs = {
              "apache", "bcmath", "bz2", "calendar", "com_dotnet",
              "Core", "ctype", "curl", "date", "dba", "dom", "enchant",
              "exif", "FFI", "fileinfo", "filter", "fpm", "ftp", "gd",
              "gettext", "gmp", "hash", "iconv", "imap", "intl", "json",
              "ldap", "libxml", "mbstring", "meta", "mysqli", "oci8",
              "odbc", "openssl", "pcntl", "pcre", "PDO", "pdo_ibm",
              "pdo_mysql", "pdo_pgsql", "pdo_sqlite", "pgsql", "Phar",
              "posix", "pspell", "readline", "Reflection", "session",
              "shmop", "SimpleXML", "snmp", "soap", "sockets", "sodium",
              "SPL", "sqlite3", "standard", "superglobals", "sysvmsg",
              "sysvsem", "sysvshm", "tidy", "tokenizer", "xml",
              "xmlreader", "xmlrpc", "xmlwriter", "xsl", "Zend OPcache",
              "zip", "zlib",
            },
          },
        },
      })

      -- TypeScript / JavaScript / Next.js
      vim.lsp.config("ts_ls", {
        settings = {
          typescript = {
            inlayHints = {
              includeInlayParameterNameHints = "all",
              includeInlayFunctionParameterTypeHints = true,
              includeInlayVariableTypeHints = true,
            },
          },
          javascript = {
            inlayHints = {
              includeInlayParameterNameHints = "all",
            },
          },
        },
      })

      -- ESLint
      vim.lsp.config("eslint", {
        settings = {
          format = { enable = true },
        },
      })

      -- Tailwind CSS（Next.js でよく使う）
      vim.lsp.config("tailwindcss", {
        filetypes = {
          "html", "css", "javascript", "javascriptreact",
          "typescript", "typescriptreact", "php", "blade",
        },
      })

      -- Terraform
      vim.lsp.config("terraformls", {})
      vim.lsp.config("tflint", {})

      -- YAML（GitHub Actions）
      vim.lsp.config("yamlls", {
        settings = {
          yaml = {
            schemas = {
              ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
              ["https://json.schemastore.org/github-action.json"]   = "/.github/actions/*/action.{yml,yaml}",
              ["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json"] = "docker-compose*.{yml,yaml}",
            },
            validate = true,
            completion = true,
          },
        },
      })

      -- JSON（package.json, tsconfig.json などのスキーマ補完）
      vim.lsp.config("jsonls", {
        settings = {
          json = {
            schemas = require("schemastore").json.schemas(),
            validate = { enable = true },
          },
        },
      })

      -- Lua
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            workspace   = { checkThirdParty = false },
          },
        },
      })

      -- Go
      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            analyses     = { unusedparams = true, shadow = true },
            staticcheck  = true,
          },
        },
      })

      vim.lsp.enable({
        "lua_ls", "intelephense", "ts_ls", "eslint", "tailwindcss",
        "jsonls", "yamlls", "terraformls", "tflint",
        "bashls", "dockerls", "gopls", "html", "cssls",
      })

      -- LSP 接続時のキーマップ
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local buf = ev.buf
          local map = function(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = buf, desc = "LSP: " .. desc })
          end
          map("gd",          vim.lsp.buf.definition,     "定義へジャンプ")
          map("gD",          vim.lsp.buf.declaration,    "宣言へジャンプ")
          map("gr",          vim.lsp.buf.references,     "参照一覧")
          map("gi",          vim.lsp.buf.implementation, "実装へジャンプ")
          map("K",           vim.lsp.buf.hover,          "ホバードキュメント")
          map("<leader>lr",  vim.lsp.buf.rename,         "リネーム")
          map("<leader>la",  vim.lsp.buf.code_action,    "コードアクション")
          map("<leader>lf",  function() vim.lsp.buf.format({ async = true }) end, "フォーマット")
        end,
      })
    end,
  },
  -- JSON/YAML のスキーマカタログ
  {
    "b0o/schemastore.nvim",
    lazy = true,
  },
  -- 補完エンジン
  {
    "hrsh7th/nvim-cmp",
    event        = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp", "hrsh7th/cmp-buffer", "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline", "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip", "rafamadriz/friendly-snippets",
    },
    config = function()
      local cmp     = require("cmp")
      local luasnip = require("luasnip")
      require("luasnip.loaders.from_vscode").lazy_load()

      cmp.setup({
        snippet = { expand = function(args) luasnip.lsp_expand(args.body) end },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"]     = cmp.mapping.scroll_docs(-4),
          ["<C-f>"]     = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"]     = cmp.mapping.abort(),
          ["<CR>"]      = cmp.mapping.confirm({ select = false }),
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then luasnip.expand_or_jump()
            else fallback() end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then luasnip.jump(-1)
            else fallback() end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp", priority = 1000 },
          { name = "luasnip",  priority = 750  },
          { name = "buffer",   priority = 500  },
          { name = "path",     priority = 250  },
        }),
        formatting = {
          format = function(entry, item)
            item.menu = ({ nvim_lsp = "[LSP]", luasnip = "[Snip]", buffer = "[Buf]", path = "[Path]" })[entry.source.name] or ""
            return item
          end,
        },
      })
    end,
  },
}
