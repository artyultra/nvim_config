--keymaps

--leader key set
vim.g.mapleader = " "

--locals variables
local keymap = vim.keymap -- for conciseness

--show highlight cursor pos hightlight group
keymap.set("n", "<leader>hi", vim.show_pos, { desc = "Show highlight groups" })

--highlight selected text
keymap.set("v", "<leader>se", '"xy/<C-r>x\\><CR>N')

-- macros
keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })
keymap.set("n", ";", ":", { desc = "move to command mode with ; instead of : " })
-- keymap.set({ "n", "v" }, "'", '"', { desc = "for reg access" })
keymap.set("n", "<C-s>", ":w<CR>")
keymap.set("n", "<C-q>", ":q<CR>")
keymap.set("n", "<LEADER><LEADER>q", ":q!<CR>")
keymap.set("n", "<LEADER>qq", ":qa<CR>")

keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

keymap.set("n", "<A-k>", ":m .-2<CR>", { desc = "move line up" })
keymap.set("v", "<A-k>", ":m -2<CR>gv", { desc = "move selected text up" })
keymap.set("n", "<A-j>", ":m .+1<CR>", { desc = "move line down" })
keymap.set("v", "<A-j>", ":m '>+1<CR>gv", { desc = "Move selected text down" })

--source line/s or file
vim.keymap.set("n", "<LEADER><LEADER>x", "<cmd>source %<CR>")
vim.keymap.set("n", "<LEADER>x", ":.lua<CR>")
vim.keymap.set("v", "<LEADER>x", ":lua<CR>")

-- toggle wrapping and linebreak for reading .md files
vim.keymap.set("n", "<leader>wr", function()
	vim.wo.wrap = not vim.wo.wrap
	vim.wo.linebreak = not vim.wo.linebreak
end)

vim.keymap.set("n", "<LEADER>fo", "za", { desc = "toggle fold" })

-- DBUI toggle
keymap.set("n", "<LEADER>db", ":DBUIToggle<CR>")

-- toggle supermaven
keymap.set("n", "<LEADER>sm", ":SupermavenToggle<CR>")

-- colorscheme picker
-- Colorscheme picker keymaps
vim.keymap.set("n", "<leader>cs", "<cmd>ColorschemePicker<cr>", { desc = "Pick colorscheme" })
vim.keymap.set("n", "<leader>cp", "<cmd>ColorschemePreview<cr>", { desc = "Preview colorschemes" })
vim.keymap.set("n", "<leader>ct", "<cmd>ColorschemePickerTelescope<cr>", { desc = "Pick colorscheme (Telescope)" })
vim.keymap.set("n", "<leader>cl", "<cmd>ColorschemeList<cr>", { desc = "List colorschemes" })
--

-- blackhole register
-- vim.keymap.set({ "n", "v" }, "m", "d", { desc = "use m for cutting" })
-- vim.keymap.set("n", "mm", "dd", { desc = "use mm for cutting" })
-- vim.keymap.set({ "n", "v" }, "d", '"_d', { desc = "Delete to black hole" })
-- vim.keymap.set({ "n", "v" }, "D", '"_D', { desc = "Delete to black hole" })
-- vim.keymap.set({ "n", "v" }, "c", '"_c', { desc = "Change to black hole" })
-- vim.keymap.set({ "n", "v" }, "C", '"_C', { desc = "Change to black hole" })
-- vim.keymap.set({ "n", "v" }, "x", '"_x', { desc = "Delete char to black hole" })
-- vim.keymap.set({ "n", "v" }, "X", '"_X', { desc = "Delete char to black hole" })
