local map = vim.keymap.set

map("n", "x", '"_x', { desc = "Delete char (no yank)" })
map("n", "+", "<C-a>", { desc = "Increment number" })
map("n", "-", "<C-x>", { desc = "Decrement number" })
map("n", "<C-a>", "gg<S-v>G", { desc = "Select all" })
