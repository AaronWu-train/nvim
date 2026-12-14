-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("i", "{<CR>", "{<CR>}<ESC>O")
vim.keymap.set("i", "jj", "<ESC>")
vim.keymap.set("i", "MM", "<ESC>$a")
vim.keymap.set("i", "NN", "<ESC>0i")
vim.keymap.set("n", "j", "gj")
vim.keymap.set("n", "k", "gk")
vim.keymap.set("n", "<TAB>", "i<TAB>")
vim.keymap.set("n", "<F12>", ":r ~/codes/main.cpp<CR> ggdd19j")
vim.keymap.set("n", "<C-a>", "ggVG")
vim.keymap.set("v", "<C-c>", '"+y')

for _, key in ipairs({ "<C-/>", "<C-_>" }) do
    vim.keymap.set("n", key, "gcc", { remap = true, desc = "Toggle line comment" })
    vim.keymap.set("x", key, "gc", { remap = true, desc = "Toggle selection comment" })
end

vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle file tree" })
vim.keymap.set("n", "<leader>p", function()
    require("fzf-lua").files({ cwd = vim.fs.root(0, ".git") or vim.fs.root(vim.fn.getcwd(), ".git") })
end, { desc = "Find project files" })
vim.keymap.set("n", "<leader>bb", "<cmd>FzfLua buffers<CR>", { desc = "Find open files" })
vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })

vim.keymap.set("n", "[b", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous file tab" })
vim.keymap.set("n", "]b", "<cmd>BufferLineCycleNext<CR>", { desc = "Next file tab" })
vim.keymap.set("n", "<leader>q", function()
    local buffer = vim.api.nvim_get_current_buf()
    if vim.bo.buftype ~= "" then
        return
    end
    if vim.bo.modified then
        vim.notify("Save the buffer before closing it.", vim.log.levels.WARN)
        return
    end
    vim.cmd.bprevious()
    if vim.api.nvim_get_current_buf() == buffer then
        vim.cmd.enew()
    end
    if vim.fn.buflisted(buffer) == 1 then
        vim.cmd.bdelete(buffer)
    end
end, { desc = "Close current file tab" })
