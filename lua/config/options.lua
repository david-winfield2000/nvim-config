-- line number
vim.opt.number = true
vim.opt.relativenumber = true
vim.api.nvim_set_hl(0, "LineNr", { fg = "#999999" })
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#00FFFF", bold = true })

-- tabs
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- skip slow python provider probe
vim.g.loaded_python3_provider = 0

-- inline diagnostics
vim.diagnostic.config({ virtual_text = true })

-- netrw
vim.g.netrw_bufsettings = "noma nomod nu rnu nobl nowrap ro"

-- misc
vim.opt.clipboard = "unnamedplus"
vim.opt.cursorline = true
vim.opt.scrolloff = 5
vim.opt.ignorecase = true

-- remove the empty startup buffer once a real file is opened
vim.api.nvim_create_autocmd("BufEnter", {
	callback = function(ev)
		if ev.file == "" or vim.bo[ev.buf].buftype ~= "" then
			return
		end
		for _, b in ipairs(vim.api.nvim_list_bufs()) do
			local empty = vim.api.nvim_buf_is_loaded(b)
				and b ~= ev.buf
				and vim.api.nvim_buf_get_name(b) == ""
				and vim.bo[b].buftype == ""
				and not vim.bo[b].modified
				and vim.fn.bufwinid(b) == -1
				and vim.api.nvim_buf_line_count(b) == 1
				and vim.api.nvim_buf_get_lines(b, 0, -1, false)[1] == ""
			if empty then
				vim.schedule(function()
					pcall(vim.api.nvim_buf_delete, b, {})
				end)
			end
		end
	end,
})
