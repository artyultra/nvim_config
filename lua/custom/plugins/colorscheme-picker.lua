return {
	{
		dir = "~/dev/nvim_plugins/colorscheme-picker.nvim", -- Local path to your plugin
		name = "colorscheme-picker.nvim",
		-- disable = true,
		config = function()
			require("colorscheme-picker").setup({
				-- Your configuration comes here
				-- custom_themes_path = "/lua/themes/",
			})
		end,
	},
}
