local setup = function()
	-- Add filetypes
	vim.filetype.add({
		filename = {
			[".zshrc"] = "zsh",
			[".zshenv"] = "zsh",
		},
	})

	-- Autoformatting Setup
	local conform = require("conform")
	conform.setup({
		formatters = {
			["ml-format"] = {
				command = "./_build/_private/default/.dev-tool/ocamlformat/ocamlformat/target/bin/ocamlformat",
				args = {
					"--enable-outside-detected-project",
					"--name",
					"$FILENAME",
					"-",
				},
			},
			shfmt = {
				-- tweak
				prepend_args = { "-i", "2", "-bn", "-ci" },
			},
		},
		formatters_by_ft = {
			["lua"] = { "stylua" },
			["blade"] = { "blade-formatter" },
			["ocaml"] = { "ml-format" },
			["ocaml_mlx"] = { "ocamlformat_mlx" },
			["javascript"] = { "prettierd" },
			["javascriptreact"] = { "prettierd" },
			["typescript"] = { "prettierd" },
			["typescriptreact"] = { "prettierd" },
			["vue"] = { "prettierd" },
			["css"] = { "prettierd" },
			["scss"] = { "prettierd" },
			["less"] = { "prettierd" },
			["html"] = { "prettierd" },
			["json"] = { "prettierd" },
			["jsonc"] = { "prettierd" },
			["yaml"] = { "prettierd" },
			["markdown"] = { "prettierd" },
			["markdown.mdx"] = { "prettierd" },
			["graphql"] = { "prettierd" },
			["handlebars"] = { "prettierd" },
			["python"] = { "ruff_format" },
			["zsh"] = { "shfmt" },
			["sh"] = { "shfmt" },
			["zig"] = { "zigfmt" },
		},
	})

	conform.formatters.injected = {
		options = {
			ignore_errors = false,
			lang_to_formatters = {
				sql = { "sleek" },
			},
		},
	}

	vim.api.nvim_create_autocmd("BufWritePre", {
		group = vim.api.nvim_create_augroup("custom-conform", { clear = true }),
		callback = function(args)
			local ft = vim.bo.filetype
			print("Formatting filetype: " .. ft)
			if ft == "blade" then
				require("conform").format({
					bufnr = args.buf,
					lsp_fallback = false,
					quiet = true,
					async = true,
				})

				return
			end

			if ft == "ocaml.mlx" then
				-- Hmmm... this is a little weird,
				-- it seems like it should be automatic, but that's OK
				require("conform").format({
					bufnr = args.buf,
					formatters = { "ocamlformat_mlx" },
					lsp_fallback = false,
				})

				return
			end

			require("conform").format({
				bufnr = args.buf,
				lsp_fallback = true,
				quiet = true,
			})
		end,
	})
end

setup()

return { setup = setup }
