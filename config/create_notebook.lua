local M = {}

-- 1. Define the template as a module-local variable (private)
local default_notebook = [[
{
    "cells": [
    {
        "cell_type": "markdown",
        "metadata": {},
        "source": [
        ""
        ]
    }
    ],
    "metadata": {
        "kernelspec": {
            "display_name": "Python 3",
            "language": "python",
            "name": "python3"
        },
        "language_info": {
            "codemirror_mode": {
                "name": "ipython"
            },
            "file_extension": ".py",
            "mimetype": "text/x-python",
            "name": "python",
            "nbconvert_exporter": "python",
            "pygments_lexer": "ipython3"
        }
    },
    "nbformat": 4,
    "nbformat_minor": 5
}
]]

-- 2. Define the logic function (private)
    local function new_notebook(filename)
        -- Ensure the filename ends with .ipynb
        local path = filename
        if not path:match("%.ipynb$") then
            path = path .. ".ipynb"
        end

        -- Check if file already exists to avoid overwriting
        local f_check = io.open(path, "r")
        if f_check then
            f_check:close()
            vim.notify("Error: File '" .. path .. "' already exists.", vim.log.levels.ERROR)
            return
        end

        local file = io.open(path, "w")
        if file then
            file:write(default_notebook)
            file:close()
            vim.cmd("edit " .. path)
            vim.notify("Created new notebook: " .. path, vim.log.levels.INFO)
        else
            vim.notify("Error: Could not open new notebook file for writing.", vim.log.levels.ERROR)
        end
    end

    -- 3. Expose a setup function to register the command
    function M.setup()
        vim.api.nvim_create_user_command('NewNotebook', function(opts)
            new_notebook(opts.args)
        end, {
        nargs = 1,
        complete = 'file',
        desc = "Create a new .ipynb file with default Jupytext metadata"
    })
end

return M

