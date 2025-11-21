return {
	{
		"echasnovski/mini.nvim",
		config = function()
			local statusline = require("mini.statusline")

			statusline.setup({
				use_icons = true,
				content = {
					active = function()
						-- Get mode with highlight group
						local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })

						-- Convert to single letters
						local mode_map = {
							["NORMAL"] = "N",
							["INSERT"] = "I",
							["VISUAL"] = "V",
							["V-LINE"] = "VL",
							["O-PENDING"] = "O",
							["V-BLOCK"] = "VB",
							["REPLACE"] = "R",
							["COMMAND"] = "C",
							["TERMINAL"] = "T",
						}
						mode = mode_map[mode] or mode:sub(1, 1) -- fallback to first letter

						-- Get various sections
						local git = statusline.section_git({ trunc_width = 75 })
						-- diff
						-- local diff = statusline.section_diff({ trunc_width = 999 })
						-- diagnostics
						-- local diagnostics = statusline.section_diagnostics({ trunc_width = 75 })
						-- lsp
						-- local lsp = statusline.section_lsp({ trunc_width = 75 })
						-- filename
						local filename = vim.fn.expand("%:t")
						-- fileinfo
						local filetype = vim.bo.filetype or "text"
						local encoding = vim.bo.fileencoding or vim.o.encoding or "utf-8"
						local format = vim.bo.fileformat or "unix"
						local fileinfo = string.format("%s %s[%s]", filetype, encoding, format)
						-- Custom location with just what you need
						local line = vim.fn.line(".")
						local col = vim.fn.col(".")
						local location = string.format("%d:%d", line, col) -- line/total:col
						-- search
						local search = statusline.section_searchcount({ trunc_width = 20 })

						return statusline.combine_groups({
							-- Mode section (leftmost)
							{ hl = mode_hl, strings = { mode } },
							-- Dev info section (git, diff, diagnostics, lsp)
							-- { hl = "MiniStatuslineDevinfo", strings = { git, diagnostics, lsp } },
							{ hl = "MiniStatuslineDevinfo", strings = { git } },
							-- Filename section (rightmost)
							{ hl = "MiniStatuslineFilename", strings = { filename } },
							-- Right align the rest
							"%=",
							-- File info and location
							{ hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
							{ hl = mode_hl, strings = { search, location } },
						})
					end,

					-- Minimal inactive window statusline
					inactive = function()
						local filename = statusline.section_filename({ trunc_width = 140 })
						return statusline.combine_groups({
							{ hl = "MiniStatuslineInactive", strings = { filename } },
						})
					end,
				},
			})

			-- Optional: Customize the highlight groups to match your theme
			vim.api.nvim_set_hl(0, "MiniStatuslineModeNormal", { fg = "#1e1e2e", bg = "#89b4fa", bold = true })
			vim.api.nvim_set_hl(0, "MiniStatuslineModeInsert", { fg = "#1e1e2e", bg = "#89b4fa", bold = true })
			vim.api.nvim_set_hl(0, "MiniStatuslineModeVisual", { fg = "#1e1e2e", bg = "#89b4fa", bold = true })
			vim.api.nvim_set_hl(0, "MiniStatuslineModeReplace", { fg = "#1e1e2e", bg = "#89b4fa", bold = true })
			vim.api.nvim_set_hl(0, "MiniStatuslineModeCommand", { fg = "#1e1e2e", bg = "#89b4fa", bold = true })
			vim.api.nvim_set_hl(0, "MiniStatuslineModeOther", { fg = "#1e1e2e", bg = "#89b4fa", bold = true })

			-- Style other sections
			vim.api.nvim_set_hl(0, "MiniStatuslineDevinfo", { fg = "#89dceb", bg = "NONE" })
			vim.api.nvim_set_hl(0, "MiniStatuslineFilename", { fg = "#cdd6f4", bg = "NONE", bold = true })
			vim.api.nvim_set_hl(0, "MiniStatuslineFileinfo", { fg = "#a6adc8", bg = "NONE" })
			vim.api.nvim_set_hl(0, "MiniStatuslineInactive", { fg = "#6c7086", bg = "NONE" })
		end,
	},
}
