return {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    config = function()
        require("copilot").setup({
            suggestion = {
                enabled = true,
                auto_trigger = true,
                keymap = {
                    accept = "<C-CR>",      -- CTRL+Enter to accept suggestion
                    next = "<C-n>",        -- CTRL+n for next suggestion
                    prev = "<C-p>",        -- CTRL+p for previous suggestion
                    dismiss = "<C-e>",     -- CTRL+e to dismiss suggestion
                },
            },
            panel = { enabled = false },  -- disable panel UI
        })
    end,
}

