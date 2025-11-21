require("custom.lazy")
require("custom.core")

-- Highlight when yanking
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- vim.api.nvim_create_autocmd("BufWritePost", {
-- 	pattern = { "*/odin_project/*/main.js" },
-- 	command = "silent !sendKeys.sh %:p",
-- })
