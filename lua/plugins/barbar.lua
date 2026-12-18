return {
	"romgrk/barbar.nvim",
	version = "^1.0.0", -- only update on new 1.x releases
	dependencies = {
		"lewis6991/gitsigns.nvim", -- git status in the bar
		"nvim-tree/nvim-web-devicons", -- file icons
	},
	init = function()
		vim.g.barbar_auto_setup = false -- lazy.nvim calls setup via opts
	end,
	event = "VeryLazy",
	keys = {
		-- Move to previous/next
		-- { "gt", "<Cmd>BufferNext<CR>", desc = "Next buffer" },
		-- { "gT", "<Cmd>BufferPrevious<CR>", desc = "Prev buffer" },

		-- Re-order to previous/next
		{ "[b", "<Cmd>BufferMovePrevious<CR>", desc = "Move buffer left" },
		{ "]b", "<Cmd>BufferMoveNext<CR>", desc = "Move buffer right" },

		-- Magic buffer-picking mode
		-- Delete mode: press 1-9 to mark/unmark a tab, Enter to close the marked tabs, Esc to cancel.
		-- Numbers stay fixed until you exit.
		{
			"<leader>bd",
			function()
				local state = require("barbar.state")
				local bbye = require("barbar.bbye")
				local snapshot = vim.deepcopy(state.buffers) -- fixed numbering
				local marked = {} ---@type table<integer, boolean>
				local order = {} ---@type integer[] marks in the order pressed
				while true do
					local nums = {}
					for i, b in ipairs(snapshot) do
						if marked[b] then
							table.insert(nums, i)
						end
					end
					local msg = "Delete mode: 1-9 mark/unmark, Bksp undo, Enter confirm, Esc cancel. Marked: "
						.. table.concat(nums, ",")
					vim.api.nvim_echo({ { msg, "ModeMsg" } }, false, {})
					vim.cmd("redraw")
					local key = vim.fn.getcharstr()
					if key == "\27" then
						marked = {} -- cancel
						break
					elseif key == "\r" then
						break
					elseif key == vim.keycode("<BS>") or key == "\8" or key == "\127" then
						local last = table.remove(order) -- undo the last mark
						if last then
							marked[last] = nil
						end
						key = ""
					end
					local bufnr = snapshot[tonumber(key) or 0]
					if bufnr then
						if marked[bufnr] then
							marked[bufnr] = nil
							for i, b in ipairs(order) do
								if b == bufnr then
									table.remove(order, i)
									break
								end
							end
						else
							marked[bufnr] = true
							table.insert(order, bufnr)
						end
					end
				end
				for _, b in ipairs(snapshot) do
					if marked[b] and vim.api.nvim_buf_is_valid(b) then
						bbye.bdelete(false, b)
					end
				end
				vim.cmd("echo ''")
			end,
			desc = "Delete buffers by number",
		},

		-- Close buffer
		{ "<leader>x", "<Cmd>BufferClose<CR>", desc = "Close buffer" },

		-- Goto buffer in position...
		{ "<leader>1", "<Cmd>BufferGoto 1<CR>", desc = "Buffer 1" },
		{ "<leader>2", "<Cmd>BufferGoto 2<CR>", desc = "Buffer 2" },
		{ "<leader>3", "<Cmd>BufferGoto 3<CR>", desc = "Buffer 3" },
		{ "<leader>4", "<Cmd>BufferGoto 4<CR>", desc = "Buffer 4" },
		{ "<leader>5", "<Cmd>BufferGoto 5<CR>", desc = "Buffer 5" },
		{ "<leader>6", "<Cmd>BufferGoto 6<CR>", desc = "Buffer 6" },
		{ "<leader>7", "<Cmd>BufferGoto 7<CR>", desc = "Buffer 7" },
		{ "<leader>8", "<Cmd>BufferGoto 8<CR>", desc = "Buffer 8" },
		{ "<leader>9", "<Cmd>BufferGoto 9<CR>", desc = "Buffer 9" },
		{ "<leader>0", "<Cmd>BufferLast<CR>", desc = "Last buffer" },
	},
	opts = {
		-- animation = true,
		-- insert_at_start = true,
		icons = { buffer_index = true },
	},
}
