return {
    "lervag/vimtex",
    lazy = false,
    init = function()
        -- Use LaTeX flavor by default
        vim.g.tex_flavor = "latex"

        -- Use latexmk as the default compiler
        vim.g.vimtex_compiler_method = "latexmk"

        -- Do not open the PDF viewer on every compile (optional)
        -- vim.g.vimtex_view_automatic = 0

        -- OS-specific viewer
        local is_mac = vim.fn.has("macunix") == 1

        if is_mac then
            -- macOS: Skim
            vim.g.vimtex_view_method = "skim"
            vim.g.vimtex_view_skim_activate = 1
            vim.g.vimtex_view_skim_sync = 1
        else
            -- Linux: Zathura
            vim.g.vimtex_view_method = "zathura"
        end

        -- Optional: don't spam quickfix with warnings
        -- vim.g.vimtex_quickfix_mode = 0
    end,
    config = function()
        -- Write Neovim server name for Skim/Zathura inverse search (nvr)
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "tex",
            callback = function()
                local servername = vim.v.servername
                if servername ~= "" then
                    -- Used by Skim on macOS; Zathura can also use it if you want
                    vim.fn.writefile({ servername }, "/tmp/vimtexserver.txt")
                end
            end,
        })
    end,
}

