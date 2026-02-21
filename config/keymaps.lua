-----------------------------------------------------------
-- Define keymaps of Neovim and installed plugins.
-----------------------------------------------------------

local function map(mode, lhs, rhs, opts)
  local options = { noremap=true, silent=true }
  if opts then
    options = vim.tbl_extend('force', options, opts)
  end
  vim.api.nvim_set_keymap(mode, lhs, rhs, options)
end
local utils = require("config.utils")

-- Change leader to a comma
vim.g.mapleader = ' '
vim.g.maplocalleader = ','

-----------------------------------------------------------
-- Neovim shortcuts
-----------------------------------------------------------

-- Disable arrow keys
map('', '<up>', '<nop>')
map('', '<down>', '<nop>')
map('', '<left>', '<nop>')
map('', '<right>', '<nop>')

-- Map Esc to jk 
map('i', '<Esc>', '<nop>')
map('i', 'jk', '<Esc>')
map('t', 'jk', [[<C-\><C-n>]], { noremap=true, silent=true })

-- Save file with space+w
map("n", "<leader>w", "<cmd>w<cr>")

-- Close current buffer with space+q
vim.keymap.set("n", "<leader>q", utils.close_buffer_gracefully, { desc = "Close buffer (keep window/Oil)" })

-- Move to start and end of lines with shift+H/L
map("n", "L", "$")
map("n", "H", "^")
map("v", "L", "$")
map("v", "H", "^")
map("o", "L", "$")
map("o", "H", "^")

-- Remap the option to use the fine-cmdline plugin
map("n", ":", "<cmd>FineCmdline<cr>", {noremap=true})

-- Fuzzyfind mappings
map("n", "<leader>ff", "<cmd>FzfLua files<cr>")
map("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>")
map("n", "<leader>fb", "<cmd>FzfLua buffers<cr>")

-- Spellcheck
map("n", "<F1>", "<cmd>setlocal spell spelllang=en_gb<cr>")

-- Oil navigate up
map("n", "-", "<cmd>Oil<cr>")

-- launch terminal at current directory
vim.keymap.set("n", "<leader>t", utils.open_terminal_at, { desc = "launch a terminal at current oil directory" })


-- bufferline config
map("n", "<localleader>h", "<cmd>BufferLineCyclePrev<cr>")
map("n", "<localleader>l", "<cmd>BufferLineCycleNext<cr>")
for i = 1, 9 do
    vim.keymap.set("n", "<localleader>" .. i, function()
        require("bufferline").go_to_buffer(i, true)
    end, { desc = "Go to buffer " .. i })
end

-----------------------------------------------------------
---- Jupyter notebooks set up
-- wrapper for quarto runner
local function quarto_run(func_name, arg)
    local ok, runner = pcall(require, "quarto.runner")
    if ok then
        runner[func_name](arg)
    else
        vim.notify("Quarto runner not available (plugin not loaded?)", vim.log.levels.ERROR)
    end
end

-- quarto runner config
vim.keymap.set("n", "<localleader>rc", function() quarto_run("run_cell") end,
    { desc = "run cell", silent = true })
vim.keymap.set("n", "<localleader>rA", function() quarto_run("run_all") end,
    { desc = "run all cells", silent = true })
vim.keymap.set("n", "<localleader>rl", function() quarto_run("run_line") end,
    { desc = "run line", silent = true })
vim.keymap.set("v", "<localleader>r",  function() quarto_run("run_range") end,
    { desc = "run visual range", silent = true })

-- molten config
vim.keymap.set("n", "<localleader>oc", ":MoltenDelete<CR>",
    { silent = true, desc = "clear output" })
vim.keymap.set("n", "<localleader>oh", ":MoltenHideOutput<CR>",
    { silent = true, desc = "hide output" })
vim.keymap.set("n", "<localleader>os", ":noautocmd MoltenEnterOutput<CR>",
    { silent = true, desc = "step into output" })
-----------------------------------------------------------

-- window splitting/management
-- Easier movement between windows with leader + hjkl
map("n", "<leader>]", "<C-w>w")   -- next window
map("n", "<leader>[", "<C-w>p")   -- previous window

-- Create splits
-- Horizontal split (current buffer)
map("n", "<leader>sh", "<cmd>split<cr>")      -- or "<C-w>s"
-- Vertical split (current buffer)
map("n", "<leader>sv", "<cmd>vsplit<cr>")     -- or "<C-w>v"

-- close window
map("n", "<leader>sx", "<cmd>close<cr>")
