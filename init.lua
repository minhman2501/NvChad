vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)
vim.wo.relativenumber = true

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "mappings"
require "snippets"
require "nvchad.autocmds"

-- NvChad's TSInstallAll uses the Tree-sitter API for Neovim 0.12.
vim.api.nvim_create_user_command("TSInstallAll", function()
  local configs = require "nvim-treesitter.configs"
  require("nvim-treesitter.install").ensure_installed(configs.get_ensure_installed_parsers())
end, {})

vim.schedule(function()
  require "mappings"
end)
