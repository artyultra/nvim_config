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

			local function truncate(str, max_width)
				if #str > max_width then
					return str:sub(1, max_width - 1) .. "…"
				end
				return str
			end

			-- Active statusline content
			local function active_content()
				local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
				mode = mode_map[mode] or mode:sub(1, 1)
				local filename = vim.fn.expand("%:t")
				local format = vim.bo.fileformat or "unix"
				local fileinfo = string.format("[%s]", format)
				local location = string.format("%d:%d", vim.fn.line("."), vim.fn.col("."))

				return statusline.combine_groups({
					{ hl = mode_hl, strings = { mode } },
					{ hl = "zxkkk", strings = { truncate(filename, 15) } },
					{ hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
					{ hl = "MiniStatuslineLocationInfo", strings = { location } },
					"%=",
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
