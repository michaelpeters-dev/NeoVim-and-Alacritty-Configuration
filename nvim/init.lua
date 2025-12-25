-- Leader key
vim.g.mapleader = " "

-- Load core config
require("config.lazy")
require("config.keymaps")

-- Editor options
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.softtabstop = 4
vim.o.relativenumber = true
vim.o.number = true

-- Colorscheme
vim.cmd("colorscheme vscode")

-- Enable LSP servers (Neovim 0.10+)
vim.lsp.enable('ts_ls')
vim.lsp.enable('clangd')
vim.lsp.enable('pyright')

