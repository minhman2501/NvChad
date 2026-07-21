return {
  {
    "hrsh7th/nvim-cmp",
    enabled = false,
  },
  {
    "saghen/blink.cmp",
    event = "InsertEnter",
    dependencies = {
      "rafamadriz/friendly-snippets",
      {
        -- snippet plugin
        "L3MON4D3/LuaSnip",
        dependencies = "rafamadriz/friendly-snippets",
        opts = {
          keep_roots = true,
          link_roots = true,
          link_children = true,
          exit_roots = false,
          update_events = { "TextChanged", "TextChangedI" },
        },
        config = function(_, opts)
          require "nvchad.configs.luasnip"
          require("luasnip").config.set_config(opts)
        end,
      },
    },
    version = "1.*",
    config = function(_, opts)
      dofile(vim.g.base46_cache .. "blink")
      require("blink.cmp").setup(opts)
    end,
    opts = {
      snippets = { preset = "luasnip" },

      appearance = {
        nerd_font_variant = "mono",
      },

      completion = {
        menu = {
          border = "rounded",
          draw = {
            -- Correct "table of tables" structure
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
              { "source_name" },
            },
            components = {
              kind_icon = {
                ellipsis = false,
                text = function(ctx)
                  return ctx.kind_icon .. ctx.icon_gap
                end,
                highlight = function(ctx)
                  return { { group = "BlinkCmpKind" .. ctx.kind, priority = 20000 } }
                end,
              },
              source_name = {
                width = { max = 5 },
                text = function(ctx)
                  local names = { lsp = "LSP", snippets = "SNP", buffer = "BUF", copilot = "AI" }
                  return "[" .. (names[ctx.source_name:lower()] or ctx.source_name:sub(1, 3)) .. "]"
                end,
                highlight = "BlinkCmpSource",
              },
            },
          },
        },
        documentation = {
          auto_show = true,
          window = { border = "rounded" },
        },
      },

      sources = {
        default = { "lsp", "buffer", "path", "snippets" },
      },

      keymap = {
        preset = "enter",
      },
    },
    opts_extend = { "sources.default" },
  },
}
