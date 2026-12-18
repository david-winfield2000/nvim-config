-- quickfix
vim.keymap.set("n", "<leader>q", ":copen<CR>", { noremap = true, silent = true })

-- misc
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "LSP rename" })
vim.keymap.set("n", "gD", vim.lsp.buf.definition, {
	desc = "Go to Definition",
})

-- recenter when making large jumps
vim.keymap.set("n", "<C-d>", "<C-d>zz", { noremap = true, silent = true })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { noremap = true, silent = true })
vim.keymap.set("n", "G", "Gzz", { noremap = true, silent = true })
vim.keymap.set("n", "n", "nzz", { noremap = true, silent = true })
vim.keymap.set("n", "N", "Nzz", { noremap = true, silent = true })

-- cpp: build only, and build + run, for the current file
vim.keymap.set("n", "<leader>cb", ":w<CR>:botright 15split | term g++ -std=c++20 % -o %:r<CR>", { desc = "C++ build" })
vim.keymap.set("n", "<leader>cr", ":w<CR>:botright 15split | term g++ -std=c++20 % -o %:r && ./%:r<CR>", { desc = "C++ build and run" })
