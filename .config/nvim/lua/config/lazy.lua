
-- General Settings
-- lua/config/options.lua
local opt = vim.opt

-- Compatibility and basic settings
opt.compatible = false
opt.showmatch = true
opt.ignorecase = true
opt.hlsearch = true
opt.incsearch = true

-- Mouse settings
opt.mouse = "a"

-- Tab and indent settings
opt.tabstop = 3
opt.softtabstop = 3
opt.expandtab = true
opt.shiftwidth = 3
opt.autoindent = true

-- Display settings
opt.wildmode = "longest,list"
opt.colorcolumn = "80"
opt.cursorline = true
opt.ttyfast = true
opt.spell = true

-- Status Column with border between numbers and signs
opt.numberwidth = 3
--opt.statuscolumn="%!v:lua.require('custom.statuscol').Statuscolumn()"
-- Clipboard and file handling
opt.clipboard = "unnamedplus"
opt.backupdir = vim.fn.expand("~/.cache/nvim")

-- GUI settings
opt.guifont = "Hack PL:h12"

-- Enable filetype detection and plugins
vim.cmd("filetype plugin indent on")
vim.cmd("syntax on")

-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"



-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    -- import your plugins
    { import = "plugins" },
  },
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
  install = { colorscheme = { "everforest" } },
  -- automatically check for plugin updates
  checker = { enabled = true },
})

-- Load keymaps after plugins are loaded
require("config.keymaps")
