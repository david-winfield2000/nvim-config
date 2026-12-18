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
		{ "gt", "<Cmd>BufferNext<CR>", desc = "Next buffer" },
		{ "gT", "<Cmd>BufferPrevious<CR>", desc = "Prev buffer" },

		-- Re-order to previous/next
		{ "[b", "<Cmd>BufferMovePrevious<CR>", desc = "Move buffer left" },
		{ "]b", "<Cmd>BufferMoveNext<CR>", desc = "Move buffer right" },

		-- Magic buffer-picking mode
		{ "<leader>bs", "<Cmd>BufferPick<CR>", desc = "Pick buffer" },
		{ "<leader>bd", "<Cmd>BufferPickDelete<CR>", desc = "Pick buffer to close" },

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
	},
}
