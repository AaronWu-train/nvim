return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
        require("nvim-treesitter").install({
            "lua",
            "cpp",
            "python",
            "typst",
            "markdown",
            "markdown_inline",
        })

        vim.api.nvim_create_autocmd("FileType", {
            pattern = {
                "lua",
                "cpp",
                "python",
                "typst",
                "markdown",
            },
            callback = function()
                vim.treesitter.start()
            end,
        })
    end,
}
