return {
	{
		"echasnovski/mini.nvim",
		config = function()
			local statusline = require("mini.statusline")

			-- Mode abbreviations
			local mode_map = {
				["NORMAL"] = "N",
				["INSERT"] = "I",
				["VISUAL"] = "V",
				["V-LINE"] = "VL",
				["V-BLOCK"] = "VB",
				["O-PENDING"] = "O",
				["REPLACE"] = "R",
				["COMMAND"] = "C",
				["TERMINAL"] = "T",
			}

			-- Active statusline content
			local function active_content()
				local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
				mode = mode_map[mode] or mode:sub(1, 1)

				local git = statusline.section_git({ trunc_width = 75 })
				local search = statusline.section_searchcount({ trunc_width = 20 })

				local filename = vim.fn.expand("%:t")
				local filetype = vim.bo.filetype or "text"
				local encoding = vim.bo.fileencoding or vim.o.encoding or "utf-8"
				local format = vim.bo.fileformat or "unix"
				local fileinfo = string.format("%s %s[%s]", filetype, encoding, format)
				local location = string.format("%d:%d", vim.fn.line("."), vim.fn.col("."))

				local file_section = filename
				if filename ~= "" then
					file_section = filename .. " | " .. fileinfo
				else
					file_section = fileinfo
				end

				return statusline.combine_groups({
					{ hl = mode_hl, strings = { mode } },
					{ hl = "MiniStatuslineDevinfo", strings = { git } },
					"%=",
					{ hl = "MiniStatuslineFileinfo", strings = { file_section } },
					{ hl = mode_hl, strings = { search, location } },
				})
			end

			-- Inactive statusline content
			local function inactive_content()
				local filename = statusline.section_filename({ trunc_width = 140 })
				return statusline.combine_groups({
					{ hl = "MiniStatuslineInactive", strings = { filename } },
				})
			end

			-- Setup
			statusline.setup({
				use_icons = true,
				content = {
					active = active_content,
					inactive = inactive_content,
				},
			})
		end,
	},
}
