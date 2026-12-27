vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

vim.keymap.set("n", "<leader>e", "<Cmd>Neotree toggle reveal<CR>", { desc = "Toggle Neo-tree" })
vim.keymap.set("n", "<leader>w", ":bd<CR>")
vim.keymap.set("n", "<leader>f", "<Cmd>Neotree focus reveal<CR>", { desc = "Focus file tree" })

-- Yank into system clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y') -- yank motion
vim.keymap.set({ "n", "v" }, "<leader>Y", '"+Y') -- yank line

-- Delete into system clipboard
vim.keymap.set({ "n", "v" }, "<leader>d", '"+d') -- delete motion
vim.keymap.set({ "n", "v" }, "<leader>D", '"+D') -- delete line

vim.keymap.set({ "n", "v" }, "<leader>x", '"_d') -- delete motion
vim.keymap.set({ "n", "v" }, "<leader>X", '"_D') -- delete line

-- Paste from system clipboard
vim.keymap.set("n", "<leader>p", '"+p') -- paste after cursor
vim.keymap.set("n", "<leader>P", '"+P') -- paste before cursor

vim.opt.backspace = { "indent", "eol", "start" }

-- Git
vim.keymap.set("n", "<leader>gs", "<Cmd>Neotree toggle float git_status<CR>", { desc = "Git Status (Neo-tree)" })
