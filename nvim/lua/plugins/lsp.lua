return {
  {
    "mason-org/mason.nvim",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {},
  },
  {
    "L3MON4D3/LuaSnip",
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      'mason-org/mason.nvim',
      'mason-org/mason-lspconfig.nvim',
    },
    config = function ()
      require'cmp'.setup {
        snippet = {
          expand = function(args)
            require'luasnip'.lsp_expand(args.body)
          end,
        },

        sources = {
          { name = "luasnip" },
          { name = "nvim_lsp" },
        },
      }


      -- Example on_attach function
      local on_attach = function(client, bufnr)
        -- Add your desired keymaps and autocmds here
          -- Example keymaps (requires general keymap setup elsewhere in your config)
          vim.api.nvim_buf_set_keymap(bufnr, 'n', 'gd', '<cmd>lua vim.lsp.buf.definition()<CR>', {noremap = true, silent = true})
          -- ... other keymaps
      end

      -- TS / JS
      vim.lsp.config("tsserver", {
        on_attach = on_attach,
        filetypes = { "typescript", "typescriptreact", "typescript.tsx" },
        cmd = { "typescript-language-server", "--stdio" },
        root_dir = vim.fs.root(0, { 'package.json', '.git' }),
      })

      -- Go
      vim.lsp.config("gopls", {
        -- Optional: Add specific gopls settings if needed
        settings = {
          gopls = {
            completeUnimported = true,
            usePlaceholders = true,
            analyses = {
              unusedparams = true,
            },
          },
        },
        -- Optional: Define file types and root patterns
        filetypes = { "go", "gomod", "gowork", "gotmpl" },
        root_dir = vim.fs.root(0, {"go.work", "go.mod", ".git"}),
        on_attach = on_attach,
      })

      -- Rust
      vim.lsp.config("rust_analyzer", {
        settings = {
          ["rust-analyzer"] = {
            checkOnSave = {
              command = "clippy", -- Use clippy for better linting on save
            },
            -- Other settings can be added here
          }
        },
        on_attach = on_attach,
      })

      -- Odin
      vim.lsp.config("ols", {
        filetypes = { "odin", "zir" },
        -- init_options = {
        --   checker_args = "-strict-style",
        --   collections = {
        --     {
        --       name = "shared",
        --       path = vim.fn.expand('$HOME/odin-lib') -- Adjust path as needed
        --     }
        --   },
        -- },
        on_attach = on_attach,
      })

      -- Zig
      vim.lsp.config("zls", {
        root_dir = vim.fs.root(0, {"zls.json", "build.zig", ".git"}),
        filetypes = { "zig", "zir" },
        on_attach = on_attach,
      })

    end,
  },
  {
    "saadparwaiz1/cmp_luasnip",
  },
}

