return {
  "FylerOrg/fyler.nvim",
  lazy = false,
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  config = function(_, opts)
    require("fyler.extensions").register {
      name = "workspace_info",
      hooks = {
        finder_refresh_post = function(finder)
          if finder.opts.kind == "floating" and finder.win_id and vim.api.nvim_win_is_valid(finder.win_id) then
            local path = vim.fn.strtrans(vim.fn.fnamemodify(finder.state.pseudo_root_path, ":~"))
            vim.api.nvim_win_set_config(finder.win_id, { title = " " .. path .. " " })
          end
        end,
      },
      decorations = {
        get_area = function()
          return "inline"
        end,
        provide = function(ctx)
          local buffers = {}
          for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
            buffers[vim.api.nvim_buf_get_name(bufnr)] = bufnr
          end

          local cells = {}
          for _, entry in ipairs(ctx.entries) do
            local bufnr = buffers[entry.path]
            if bufnr then
              local count = vim.diagnostic.count(bufnr)
              local errors = count[vim.diagnostic.severity.ERROR]
              local warnings = count[vim.diagnostic.severity.WARN]
              local chunks = {}
              if errors then
                chunks[#chunks + 1] = { " E" .. errors, "DiagnosticError" }
              end
              if warnings then
                chunks[#chunks + 1] = { " W" .. warnings, "DiagnosticWarn" }
              end
              if #chunks > 0 then
                cells[entry.id] = { chunks = chunks }
              end
            end
          end
          return cells
        end,
      },
    }

    require("fyler.extensions").register {
      name = "permissions",
      decorations = {
        provide = function(ctx)
          local cells = {}
          for _, entry in ipairs(ctx.entries) do
            local mode = vim.fn.getfperm(entry.link or entry.path)
            if mode ~= "" then
              cells[entry.id] = { chunks = { { mode .. "  ", "FylerPermissions" } } }
            end
          end
          return cells
        end,
      },
    }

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

    local function apply_highlights(highlights)
      for name, highlight in pairs(highlights) do
        vim.api.nvim_set_hl(0, name, highlight)
      end
    end

    local function apply_nvchad_theme()
      apply_highlights(require("base46").turn_str_to_color {
        FylerNormal = { fg = "base05" },
        FylerDirectoryIcon = { fg = "yellow" },
        FylerDirectoryName = { fg = "yellow", bold = true },
        FylerFloat = { fg = "base05" },
        FylerFloatBorder = { fg = "base04" },
        FylerFloatTitle = { fg = "yellow", bold = true },
        FylerFloatFooter = { fg = "base04" },
        FylerCursorLine = { bg = "base02" },
        FylerPermissions = { fg = "cyan" },
        FylerGitModified = { fg = "yellow" },
        FylerGitStaged = { fg = "green" },
        FylerGitDeleted = { fg = "red" },
        FylerGitRenamed = { fg = "blue" },
        FylerGitConflict = { fg = "red" },
        FylerGitUntracked = { fg = "cyan" },
      })
    end

    local function apply_colorscheme()
      local groups = {
        FylerNormal = "Normal",
        FylerDirectoryIcon = "Directory",
        FylerDirectoryName = "Directory",
        FylerFloat = "Normal",
        FylerFloatBorder = "FloatBorder",
        FylerFloatTitle = "Title",
        FylerFloatFooter = "Normal",
        FylerPermissions = "Special",
        FylerGitModified = "Changed",
        FylerGitStaged = "Added",
        FylerGitDeleted = "Removed",
        FylerGitRenamed = "Directory",
        FylerGitConflict = "DiagnosticError",
        FylerGitUntracked = "Special",
      }
      local highlights = { FylerCursorLine = { link = "CursorLine" } }
      for name, source in pairs(groups) do
        local color = vim.api.nvim_get_hl(0, { name = source, link = false })
        highlights[name] = { fg = color.fg, bold = name == "FylerFloatTitle" or name == "FylerDirectoryName" }
      end
      apply_highlights(highlights)
    end

    local group = vim.api.nvim_create_augroup("FylerTheme", { clear = true })
    vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = apply_colorscheme })
    vim.api.nvim_create_autocmd("User", { group = group, pattern = "NvThemeReload", callback = apply_nvchad_theme })
    apply_nvchad_theme()
  end,
  opts = {
    kind = "floating",
    mappings = {
      n = {
        ["<C-S>"] = {
          action = function()
            vim.cmd.write()
          end,
          desc = "Save Fyler changes",
        },
      },
    },
    extensions = {
      git = {
        enabled = true,
        inline = true,
        icons = {
          [" M"] = { icon = "M", hl = "FylerGitModified" },
          ["M "] = { icon = "M", hl = "FylerGitStaged" },
          ["MM"] = { icon = "M", hl = "FylerGitStaged" },
          ["A "] = { icon = "A", hl = "FylerGitStaged" },
          ["AM"] = { icon = "AM", hl = "FylerGitModified" },
          [" D"] = { icon = "D", hl = "FylerGitDeleted" },
          ["D "] = { icon = "D", hl = "FylerGitStaged" },
          ["R "] = { icon = "R", hl = "FylerGitRenamed" },
          ["UU"] = { icon = "!", hl = "FylerGitConflict" },
        },
      },
      permissions = { enabled = true },
      workspace_info = { enabled = true },
    },
    integrations = { icon = "mini_icons" },
    ui = {
      decorations = { area = "column_end" },
      indent_guides = true,
    },
    kind_presets = {
      floating = {
        width = "56%",
        height = "74%",
        border = "rounded",
        title = " Files ",
        title_pos = "left",
        footer = " ↵ Open  - Up  g. Hidden  q Close ",
        footer_pos = "left",
        win_opts = {
          cursorline = true,
          cursorlineopt = "line",
          winblend = 0,
          winhighlight = table.concat({
            "Normal:FylerFloat",
            "NormalFloat:FylerFloat",
            "FloatBorder:FylerFloatBorder",
            "FloatTitle:FylerFloatTitle",
            "FloatFooter:FylerFloatFooter",
            "CursorLine:FylerCursorLine",
          }, ","),
        },
      },
    },
  },
}
