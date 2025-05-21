return {
	{
		"hrsh7th/nvim-cmp",
		lazy = false,
		priority = 100,
		dependencies = {
			"onsails/lspkind.nvim",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-buffer",
			{ "L3MON4D3/LuaSnip", build = "make install_jsregexp" },
			"saadparwaiz1/cmp_luasnip",
			"roobert/tailwindcss-colorizer-cmp.nvim",
			{
				"supermaven-inc/supermaven-nvim",
				config = function()
					require("supermaven-nvim").setup({
						filetypes = {
							"env",
							"dockerfile",
							"html",
							"javascript",
							"json",
							"lua",
							"markdown",
							"python",
							"rust",
							"toml",
							"typescript",
							"yaml",
							"vue",
							"xml",
							"go",
						},
						settings = {
							-- Enable diagnostics
							diagnostics = true,
							-- Enable formatting
							formatting = true,
							-- Enable schema completion
							schema = true,
							-- Enable the hover
							hover = true,
							-- Enable completion
							completion = true,
							-- Enable signature help
							signatureHelp = true,
							-- Enable code actions
							codeActions = true,
							-- Enable diagnostics
						},
					})
				end,
			},
		},
		config = function()
			require("custom.completion")
		end,
	},
}
