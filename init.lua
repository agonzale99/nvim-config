vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Leader keys
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true

-- Core configuration
require("core.options")
require("core.keymaps")
require("core.autocmds")
require("core.lsp")

--Plugin manager
require("config.lazy")

-- LSP  configuration
vim.lsp.enable("clangd")

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true

-- Appearance
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "80"
vim.opt.wrap = false

-- Navigation
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- Windows
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Persistent undo
vim.opt.undofile = true

