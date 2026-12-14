return {
    {
        "stevearc/conform.nvim",
        config = function()
            local conform = require("conform")

            conform.setup({
                formatters = {
                    black = {
                        command = "uvx",
                        prepend_args = { "black" },
                    },
                },
                formatters_by_ft = {
                    c = { "clang-format" },
                    cpp = { "clang-format" },
                    python = { "black" },
                    lua = { "stylua" },
                    tex = { "tex-fmt" },
                },
            })

            vim.keymap.set({ "n", "v" }, "<leader>ff", function()
                conform.format({
                    lsp_fallback = true,
                    async = true,
                    timeout = 500,
                })
            end, { desc = "Format file or selection" })
        end,
    },
}
