-- line number
vim.opt.number = true
vim.opt.relativenumber = true
vim.api.nvim_set_hl(0, "LineNr", {
	fg = "#999999",
})
vim.api.nvim_set_hl(0, "CursorLineNr", {
	fg = "#00FFFF",
	bold = true,
})

-- tabs
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- misc
vim.opt.clipboard = "unnamedplus"
vim.opt.cursorline = true
vim.opt.scrolloff = 5
vim.opt.ignorecase = true
vim.g.loaded_python3_provider = 0 -- skip slow python provider probe

-- skip slow python provider probe
vim.g.loaded_python3_provider = 0

-- inline diagnostics
vim.diagnostic.config({
	virtual_text = true,
	update_in_insert = true,
})

-- line length
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "markdown", "text" },
	callback = function()
		vim.opt_local.textwidth = 80
		vim.opt_local.colorcolumn = "81"
	end,
})

-- netrw
vim.g.netrw_bufsettings = "noma nomod nu rnu nobl nowrap ro"
