return {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter", -- Load only when typing
    dependencies = {
        "hrsh7th/cmp-buffer",   -- Suggest words from current buffer
        "hrsh7th/cmp-path",     -- Suggest file paths
        "hrsh7th/cmp-nvim-lsp", -- Suggest things from LSP servers
        "L3MON4D3/LuaSnip",     -- Snippet engine (required for cmp)
        "saadparwaiz1/cmp_luasnip", -- Adapter for LuaSnip
    },
    config = function()
        local cmp = require("cmp")
        local luasnip = require("luasnip")

        cmp.setup({
            snippet = {
                expand = function(args)
                    luasnip.lsp_expand(args.body) -- For `luasnip` users.
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                ["<C-f>"] = cmp.mapping.scroll_docs(4),
                ["<C-e>"] = cmp.mapping.abort(), -- Close the menu without accepting
                ["<C-Space>"] = cmp.mapping.complete(), -- Manually trigger completion
                ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Enter to confirm
                ["<Tab>"] = cmp.mapping(function(fallback)
                    if cmp.visible() then
                        cmp.select_next_item()
                    elseif luasnip.expand_or_jumpable() then
                        luasnip.expand_or_jump()
                    else
                        fallback()
                    end
                end, { "i", "s" }),
                ["<S-Tab>"] = cmp.mapping(function(fallback)
                    if cmp.visible() then
                        cmp.select_prev_item()
                    elseif luasnip.jumpable(-1) then
                        luasnip.jump(-1)
                    else
                        fallback()
                    end
                end, { "i", "s" }),
            }),
            sources = cmp.config.sources({
                { name = "nvim_lsp" }, -- Prioritize LSP suggestions
                { name = "luasnip" },  -- Snippets
            }, {
                    { name = "buffer" },   -- Fallback to text in buffer
                    { name = "path" },     -- File system paths
                }),
        })
    end
}

