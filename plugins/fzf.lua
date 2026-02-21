return {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    init = function()
        -- Determine the root directory at startup
        local function get_root()
            -- Check for arguments passed to the nvim command (e.g., nvim some_file)
            local first_arg = vim.fn.argv()[1]
            if first_arg then
                -- Check if the argument is a directory or a file
                local stat = vim.loop.fs_stat(first_arg)
                if stat and stat.type == "directory" then
                    return first_arg
                else
                    -- If it's a file, return its parent directory
                    return vim.fn.fnamemodify(first_arg, ":p:h")
                end
            end
            -- If no arguments, fall back to the current working directory
            return vim.fn.getcwd()
        end

        -- Store the determined root in a global variable
        vim.g.fzf_startup_dir = get_root()
    end,
    config = function()
        require("fzf-lua").setup({
            files = {
                -- Use the startup directory we determined
                cwd = vim.g.fzf_startup_dir,
            },
            live_grep = {
                cwd = vim.g.fzf_startup_dir
            },
            grep = {
                cwd = vim.g.fzf_startup_dir
            }
        })
    end
}

