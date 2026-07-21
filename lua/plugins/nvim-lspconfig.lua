return {
  "neovim/nvim-lspconfig",
  config = function()
    local base = require "nvchad.configs.lspconfig"
    local capabilities = require("blink.cmp").get_lsp_capabilities()

    local servers = {
      "lua_ls",
      "vtsls",
      "emmet_ls",
      "tailwindcss",
      "svelte",
      "cssls",
      "pyright",
      "djlsp",
    }
    -- Enable all servers
    vim.lsp.enable(servers)

    -- Global config
    vim.lsp.config("*", {
      on_attach = base.on_attach,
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
            maxTsServerMemory = 4096, -- 🔥 huge perf boost
          },
        },
      },

      filetypes = {
        "javascript",
        "typescript",
        "javascriptreact",
        "typescriptreact",
        "vue",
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
  end,
}
