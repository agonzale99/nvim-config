local map = vim.keymap.set

-- Save and quit
map("n", "<leader>w", "<cmd>write<CR>", {
    desc = "Save file",
})

map("n", "<leader>q", "<cmd>quit<CR>", {
    desc = "Quit window",
})

-- Clear search highlighting
map("n", "<Esc>", "<cmd>nohlsearch<CR>", {
    desc = "Clear search highlighting",
})

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window below" })
map("n", "<C-k>", "<C-w>k", { desc = "Window above" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Window creation
map("n", "<leader>sv", "<cmd>vsplit<CR>", {
    desc = "Split vertically",
})

map("n", "<leader>sh", "<cmd>split<CR>", {
    desc = "Split horizontally",
})
