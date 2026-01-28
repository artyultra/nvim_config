return {
	"NvChad/nvim-colorizer.lua",
	event = { "BufReadPre", "BufNewFile" },
	priority = 1000,
	config = function()
		require("colorizer").setup({
			-- user_default_options = {
			-- 	names = false, -- disable named colors like "Red"
			-- 	rgb_fn = true, -- enable rgb() css functions
			-- 	hsl_fn = true, -- enable hsl() css functions
			-- 	tailwind = false, -- enable tailwind colors
			-- },
		})
	end,
}
