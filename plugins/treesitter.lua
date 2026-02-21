return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local ts = require("nvim-treesitter")
        ts.setup({
            install_dir = vim.fn.stdpath("data") .. "/site",
        })

        -- install parsers (optional)
        ts.install({
            "bash","c","html","javascript","json","lua",
            "markdown","markdown_inline","python","query",
            "regex","tsx","typescript","vim","vimdoc","yaml",
        })

        -- enable highlighting
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(ev)
                pcall(vim.treesitter.start, ev.buf)
            end,
        })
    end,
}

