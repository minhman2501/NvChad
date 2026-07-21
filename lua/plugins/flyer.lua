return {
  "FylerOrg/fyler.nvim",
  lazy = false,
  dependencies = {
    {
      "nvim-mini/mini.icons",
      opts = {},
    },
  },
  config = function(_, opts)
    require("fyler").setup(opts)

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("FylerNvChadCompat", { clear = true }),
      pattern = "fyler_finder",
      callback = function()
        for _, tabpage in ipairs(vim.api.nvim_list_tabpages()) do
          local buffers = vim.t[tabpage].bufs
          if buffers then
            vim.t[tabpage].bufs = vim.tbl_filter(vim.api.nvim_buf_is_valid, buffers)
          end
        end
      end,
    })
  end,
  opts = {
    kind = "floating",
    integrations = {
      icon = "mini_icons",
    },
    kind_presets = {
      floating = {
        border = "rounded",
        title = " Fyler ",
        title_pos = "center",
      },
    },
    hooks = {
      on_highlight = function(highlights)
        local colors = require("base46").get_theme_tb "base_30"
        local base16 = require("base46").get_theme_tb "base_16"

        highlights.FylerDirectoryIcon = { fg = colors.blue }
        highlights.FylerDirectoryName = { fg = colors.blue, bold = true }
        highlights.FylerNormal = { fg = base16.base05 }
        highlights.FylerFloatBorder = { link = "FloatBorder" }
        highlights.FylerFloatTitle = { fg = colors.blue, bold = true }
      end,
    },
  },
}
