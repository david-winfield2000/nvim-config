return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = {
				"isort",
				"ruff",
				"black",
			},
			go = {
				"gofmt",
				"goimports",
			},
			c = { "clang-format" },
			cpp = { "clang-format" },
			["_"] = { "prettier" },
		},
		formatters = {
			prettier = {
				prepend_args = { "--prose-wrap", "preserve" },
			},
		},
		format_on_save = {
			timeout_ms = 2000,
			lsp_fallback = true,
		},
	},
	config = function(_, opts)
		require("conform").setup(opts)
	end,
}
