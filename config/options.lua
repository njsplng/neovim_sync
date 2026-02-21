-- set relativenumber & number
vim.opt.number = true
vim.opt.relativenumber = true

-- set ai (autoindent)
vim.opt.autoindent = true

-- set tabstop=4
vim.opt.tabstop = 4

-- set shiftwidth=4
vim.opt.shiftwidth = 4

-- set ls=2 (laststatus=2) - Always show status line
vim.opt.laststatus = 2

-- 4-space editing
vim.opt.softtabstop = 4
vim.opt.expandtab = true -- Use spaces instead of tabs

-- copy to system keyboard when yanking
vim.opt.clipboard = "unnamedplus"

-- specify the relevant venv for nvim config
vim.g.python3_host_prog = vim.fn.expand("~/.nvim_python/bin/python3")

-- specify colorscheme
vim.opt.termguicolors = true

-- specify foldmethod
vim.opt.foldmethod = "indent"
