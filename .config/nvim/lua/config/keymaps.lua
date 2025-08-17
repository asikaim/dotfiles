-- lua/config/keymaps.lua
local map = vim.keymap.set

-- Window navigation
map("n", "<C-Up>", "<C-w>w", { desc = "Cycle through windows" })
map("n", "<C-Down>", "<C-w>p", { desc = "Go to previous window" })

