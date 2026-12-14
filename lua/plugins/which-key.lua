return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        spec = {
            { "<leader>b", group = "Buffers" },
            { "<leader>f", group = "Format" },
            { "<leader>t", group = "Terminal / Typst" },
        },
    },
}
