return {
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				ruby = { "rubocop" },
				python = { "ruff" },
				java = { "google-java-format" },
			},
		},
	},
}
