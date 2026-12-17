local opts = require "nvchad.configs.treesitter"
opts.ensure_installed = {
  "lua",
  "css",
  "html",
  "json",
  "vue",
  "scss",
  "javascript",
  "typescript",
  "tsx",
  "svelte",
  "python",
  "go",
  "gomod",
  "gosum",
  "gowork",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  main = "nvim-treesitter.configs",
  build = ":TSUpdate",
  opts = opts,
}
