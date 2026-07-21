require "nvchad.mappings"

-- add yours here
local map = vim.keymap.set
local del = vim.keymap.del

local tabufline = require "nvchad.tabufline"

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

del("n", "<Tab>")
del("n", "<S-Tab>")
del("n", "<leader>x")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
local mappings = {
  n = {
    --Tmux Navigation
    ["<C-h>"] = { "<cmd>TmuxNavigateLeft<cr>", "window left" },
    ["<C-j>"] = { "<cmd>TmuxNavigateDown<cr>", "window down" },
    ["<C-k>"] = { "<cmd>TmuxNavigateUp<cr>", "window up" },
    ["<C-l>"] = { "<cmd>TmuxNavigateRight<cr>", "window right" },
    --Buffer
    ["<S-l>"] = {
      function()
        tabufline.next()
      end,
      "Buffer goto next",
    },
    ["<S-h>"] = {
      function()
        tabufline.prev()
      end,
      "Buffer goto previous",
    },
    ["<C-q>"] = {
      function()
        tabufline.close_buffer()
      end,
      "Buffer close",
    },
    ["<C-A-q>"] = {
      function()
        tabufline.closeAllBufs(false)
      end,
      "Close all buffers except current",
    },

    --Open LazyVim
    ["<leader>ll"] = { "<cmd>Lazy<cr>", "Open Lazy Vim" },

    --Open Mason
    ["<leader>lm"] = { "<cmd>Mason<cr>", "Open Mason" },

    -- Open LSP status
    ["<leader>li"] = { "<cmd>checkhealth vim.lsp<cr>", "Open Language Server Info" },

    -- fzf-lua (Replacing Telescope)
    ["<leader>ff"] = { "<cmd>FzfLua files<CR>", "Find files (fzf)" },
    ["<leader>fa"] = { "<cmd>FzfLua files resume=true<CR>", "Find all files (fzf)" },
    ["<leader>fw"] = { "<cmd>FzfLua live_grep<CR>", "Live grep (fzf)" },
    ["<leader>fh"] = { "<cmd>FzfLua help_tags<CR>", "Help page (fzf)" },
    ["<leader>fo"] = { "<cmd>FzfLua oldfiles<CR>", "Find oldfiles (fzf)" },
    ["<leader>fz"] = { "<cmd>FzfLua lgrep_curbuf<CR>", "Find in current buffer (fzf)" },
    ["<leader>cm"] = { "<cmd>FzfLua git_commits<CR>", "Git commits (fzf)" },

    -- Fyler
    ["<leader>e"] = {
      function()
        require("fyler").toggle()
      end,
      "Toggle Fyler",
    },
    ["<C-n>"] = {
      function()
        require("fyler").toggle()
      end,
      "Toggle Fyler",
    },
  },
}

for mode, maps in pairs(mappings) do
  for key, val in pairs(maps) do
    map(mode, key, val[1], { desc = val[2] })
  end
end
