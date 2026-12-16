local opt = vim.opt
   
vim.g.mapleader = " "
vim.g.maplocalleader = " "

opt.number = true
opt.relativenumber = true

opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.smartindent = true

vim.opt.guicursor = "n-v-c-sm:hor20,i-ci-ve-t:ver25,r-cr-o:hor20"

vim.opt.showtabline = 2

local no_lsp = vim.fn.filereadable(vim.fn.stdpath("config") .. "/.no-lsp") == 1

-- Lazy.nvim
require("config.lazy")

-- LSP
if not no_lsp then
    require("config.lsp")
end

-- Keymaps & Autocmds
require("config.keymaps")
require("config.autocmds")

vim.cmd("colorscheme pryanik-theme")
