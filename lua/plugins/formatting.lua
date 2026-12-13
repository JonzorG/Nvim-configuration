return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")

		conform.setup({
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "isort", "black" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				cuda = { "clang-format" },
			},
			formatters = {
				isort = {
					prepend_args = { "--profile", "black", "--line-length", "79" },
				},
				black = {
					prepend_args = { "--line-length", "79", "--preview", "--enable-unstable-feature", "string_processing" },
				},
				["clang-format"] = {
					prepend_args = { "-fallback-style=Google" },
				},
			},
			format_on_save = {
				lsp_fallback = true,
				async = false,
				timeout_ms = 2500,
			},
		})

		vim.keymap.set({ "n", "v" }, "<leader>mp", function()
			conform.format({
				lsp_fallback = true,
				async = false,
				timeout_ms = 2500,
			})
		end, { desc = "Format file or range (in visual mode)" })
	end,
}
