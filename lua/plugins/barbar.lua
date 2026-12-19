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
		-- -- Move to previous/next
		-- { "gT", "<Cmd>BufferPrevious<CR>", desc = "Prev buffer" },
		-- { "gt", "<Cmd>BufferNext<CR>", desc = "Next buffer" },

		-- -- Re-order to previous/next
		-- { "[b", "<Cmd>BufferMovePrevious<CR>", desc = "Move buffer left" },
		-- { "]b", "<Cmd>BufferMoveNext<CR>", desc = "Move buffer right" },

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

		-- -- Pin/unpin buffer
		-- { "<leader>bp", "<Cmd>BufferPin<CR>", desc = "Pin buffer" },

		-- Close buffer
		{ "<leader>x", "<Cmd>BufferClose<CR>", desc = "Close buffer" },

		-- Magic buffer-picking mode
		-- { "<leader>p", "<Cmd>BufferPick<CR>", desc = "Pick buffer" },
		-- Delete mode: press 1-9 to close that tab, Esc to exit
		{
			"<leader>bd",
			function()
				local state = require("barbar.state")
				local render = require("barbar.ui.render")
				while true do
					render.update()
					vim.api.nvim_echo({ { "Close buffer: 1-9, Esc to exit", "ModeMsg" } }, false, {})
					vim.cmd("redraw")
					local key = vim.fn.getcharstr()
					if key == "\27" then
						break
					end
					local bufnr = state.buffers[tonumber(key) or 0]
					if bufnr then
						require("barbar.bbye").bdelete(false, bufnr)
						vim.wait(50) -- let barbar update its tab list
					end
				end
				vim.cmd("echo ''")
			end,
			desc = "Close buffers by number",
		},

		-- -- Sort automatically by...
		-- { "<leader>bb", "<Cmd>BufferOrderByBufferNumber<CR>", desc = "Sort by buffer number" },
		-- { "<leader>bn", "<Cmd>BufferOrderByName<CR>", desc = "Sort by name" },
		-- { "<leader>bd", "<Cmd>BufferOrderByDirectory<CR>", desc = "Sort by directory" },
		-- { "<leader>bl", "<Cmd>BufferOrderByLanguage<CR>", desc = "Sort by language" },
		-- { "<leader>bw", "<Cmd>BufferOrderByWindowNumber<CR>", desc = "Sort by window number" },
	},
	opts = {
		icons = { buffer_index = true }, -- show position numbers on tabs
	},
}
