return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
        -- 1. Get the capabilities (needed for cmp autocompletion)
        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        -- 2. Define the list of servers you want
        local servers = {
            pyright = {},
            bashls = {},
            gopls = {},
            yamlls = {},
            texlab = {},
            lua_ls = {
                settings = {
                    Lua = {
                        diagnostics = { globals = { "vim" } },
                    },
                },
            },
        }

        -- 3. Loop through servers and use the NEW Native 0.11 API
        for server, config in pairs(servers) do
            -- Merge capabilities into the specific config
            config.capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- Register the config with Neovim's internal registry
            -- (This replaces the old lspconfig[server].setup call)
            vim.lsp.config[server] = config
        end

        -- 4. Enable the servers globally (or per filetype, but global is easier for now)
        for server, _ in pairs(servers) do
            vim.lsp.enable(server)
        end

        -- 5. Set up Keymaps (This part stays largely the same)
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
                local client = vim.lsp.get_client_by_id(args.data.client_id)
                local opts = { buffer = args.buf }

                vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
                vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
                vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
                vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
            end,
        })
    end,
}

