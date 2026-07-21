return {
  {
    "nvim-telescope/telescope.nvim",
    enabled = false,
  },
  {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = "FzfLua",
    config = function(_, opts)
      local fzf = require "fzf-lua"

      local function set_highlights()
        local colors = require("base46").get_theme_tb "base_30"
        local base16 = require("base46").get_theme_tb "base_16"
        local set_hl = vim.api.nvim_set_hl
        local surface = colors.black2

        set_hl(0, "FzfLuaNormal", { fg = base16.base05, bg = surface })
        set_hl(0, "FzfLuaBorder", { fg = colors.grey, bg = surface })
        set_hl(0, "FzfLuaTitle", { fg = colors.blue, bg = surface, bold = true })
        set_hl(0, "FzfLuaCursorLine", { bg = colors.one_bg2 })
        set_hl(0, "FzfLuaSearch", { fg = colors.orange, bold = true })
        set_hl(0, "FzfLuaPreviewNormal", { fg = base16.base05, bg = surface })
        set_hl(0, "FzfLuaPreviewBorder", { fg = colors.grey, bg = surface })
        set_hl(0, "FzfLuaPreviewTitle", { fg = colors.blue, bg = surface, bold = true })
        set_hl(0, "FzfLuaFzfMatch", { fg = colors.orange, bold = true })
        set_hl(0, "FzfLuaFzfPointer", { fg = colors.blue })
        set_hl(0, "FzfLuaFzfMarker", { fg = colors.blue })
        set_hl(0, "FzfLuaFzfPrompt", { fg = colors.blue })
        set_hl(0, "FzfLuaFzfInfo", { fg = colors.grey_fg })
      end

      fzf.setup(opts)
      set_highlights()
      vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("FzfLuaTheme", { clear = true }),
        callback = set_highlights,
      })
    end,
    opts = {
      fzf_colors = true,
      winopts = {
        winblend = 0,
        preview = {
          layout = "vertical",
          vertical = "up:55%",
          winopts = {
            winblend = 0,
          },
        },
      },
    },
  },
}
