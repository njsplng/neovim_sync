return {
    "GCBallesteros/jupytext.nvim",
    opts = {
        jupytext = "~/.nvim_python/bin/jupytext"
    },
    config = function ()
        require("jupytext").setup({
            style = "markdown",
            output_extension = "md",
            force_ft = "markdown",
        })
    end
}
