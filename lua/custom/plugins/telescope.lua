-- telecope
return {
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.8",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-file-browser.nvim" },
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		},
		config = function()
			--variables
			local telescope = require("telescope.builtin")

			--config
			require("telescope").setup({
				pickers = {
					find_files = {
						theme = "ivy",
						show_hidden = true,
					},
					git_files = {
						theme = "ivy",
					},
				},
				extensions = {
					fzf = {},
				},
				defaults = {
					file_ignore_patterns = { "node_modules", ".git", "__pycache__" },
				},
			})

			require("telescope").load_extension("fzf")
			-- keymaps
			local keymap = vim.keymap
			keymap.set("n", "<LEADER>ff", telescope.find_files)
			keymap.set("n", "<LEADER>fg", telescope.git_files)
			keymap.set("n", "<LEADER>gr", telescope.live_grep)
			keymap.set("n", "<LEADER>en", function()
				telescope.find_files({
					cwd = vim.fn.stdpath("config"),
				})
			end)
			keymap.set("n", "<LEADER>ae", function()
				telescope.find_files({
					cwd = vim.env.HOME .. "/.config/aerospace",
				})
			end)
			keymap.set("n", "<LEADER>ni", function()
				telescope.find_files({
					cwd = "/etc/nixos",
					hidden = true,
				})
			end)
		end,
	},
}
