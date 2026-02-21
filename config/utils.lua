local M = {}

-- Define the function as part of the module table 'M'
function M.close_buffer_gracefully()
    if vim.bo.filetype == "oil" then
        vim.notify("Already at Oil (Root)", vim.log.levels.INFO)
        return
    end

    local bufs = vim.tbl_filter(function(buf)
        return vim.api.nvim_buf_get_option(buf, "buflisted")
    end, vim.api.nvim_list_bufs())

    local current_buf = vim.api.nvim_get_current_buf()

    if #bufs == 1 and bufs[1] == current_buf then
        vim.cmd("Oil")
        pcall(vim.api.nvim_buf_delete, current_buf, { force = false })
    else
        local ok, mini_bufremove = pcall(require, "mini.bufremove")
        if ok then
            mini_bufremove.delete(0, false)
        else
            vim.cmd("bdelete")
        end
    end
end

function M.open_terminal_at()
    local dir = nil

    -- 1. Check if we are in an oil buffer
    -- We check filetype first to avoid unnecessary require calls on every keypress
    if vim.bo.filetype == "oil" then
        local ok, oil = pcall(require, "oil")
        if ok then
            dir = oil.get_current_dir()
        end
    end

    -- 2. Fallback: Get directory of current file
    if not dir then
        dir = vim.fn.expand("%:p:h")
    end

    -- 3. Safety Fallback: Use Neovim's CWD if current buffer has no path (e.g., new empty buffer)
    if dir == "" then
        dir = vim.fn.getcwd()
    end

    -- start terminal in horizontal split
    vim.cmd("belowright split")                     -- horizontal split at bottom [web:80]
    vim.cmd("lcd " .. vim.fn.fnameescape(dir))      -- set local cwd for this window
    vim.cmd("terminal")                             -- open terminal in this window [web:89]
end

-- Return the table so other files can require it
return M

