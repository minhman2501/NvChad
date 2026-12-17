return {
  "neovim/nvim-lspconfig",
  config = function()
    local base = require "nvchad.configs.lspconfig"
    local capabilities = require("blink.cmp").get_lsp_capabilities()

    local function on_attach(client, bufnr)
      base.on_attach(client, bufnr)

      vim.keymap.set("n", "K", function()
        vim.lsp.buf.hover {
          border = "rounded",
          anchor_bias = "above",
        }
      end, { buffer = bufnr, desc = "LSP hover documentation" })
    end

    local servers = {
      "lua_ls",
      "vtsls",
      "emmet_ls",
      "tailwindcss",
      "svelte",
      "cssls",
      "pyright",
      "djlsp",
      "marksman",
      "gopls",
    }
    -- Global config
    vim.lsp.config("*", {
      on_attach = on_attach,
      on_init = base.on_init,
      capabilities = capabilities,
    })

    -- Tailwind override
    vim.lsp.config("tailwindcss", {
      filetypes = { "javascriptreact", "typescriptreact", "svelte" },
    })

    -- ✅ vtsls override (important)
    vim.lsp.config("vtsls", {
      settings = {
        typescript = {
          tsserver = {
            maxTsServerMemory = 8192, -- 🔥 huge perf boost
          },
        },
      },

      filetypes = {
        "javascript",
        "typescript",
        "javascriptreact",
        "typescriptreact",
      },
    })

    vim.lsp.config("svelte", {
      settings = {
        svelte = {
          plugin = {
            svelte = { format = { enable = false } }, -- We use none-ls for this
          },
        },
      },
    })

    vim.lsp.enable(servers)
  end,
}
