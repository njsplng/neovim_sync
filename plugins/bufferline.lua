return {
    'akinsho/bufferline.nvim',
    version = "*",
    dependencies = 'nvim-tree/nvim-web-devicons',
    config = function()
        require("bufferline").setup{
            options = {
                numbers = "ordinal",
                enforce_regular_tabs = false,
                show_close_icon = false
            }
        }
    end,
}

