return {
	{
		"nvim-telescope/telescope.nvim",

		tag = "v0.2.2",

		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope-live-grep-args.nvim",
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make", -- required to build the fzf C extension
			},
		},

		config = function()
			local builtin = require("telescope.builtin")
			local telescope = require("telescope")

			-- LSP pickers render the path in a fixed-width column that gets cut
			-- off on the right. Truncate from the left instead so the filename
			-- (the part that actually differs) stays visible.
			local fname_width = 50
			local function tail_path(_, path)
				path = vim.fn.fnamemodify(path, ":.")
				local max = fname_width - 10 -- leave room for ":lnum:col"
				if #path > max then
					path = "…" .. path:sub(-(max - 1))
				end
				return path
			end
			local lsp_picker = { fname_width = fname_width, path_display = tail_path }

			telescope.setup({
				pickers = {
					find_files = {
						hidden = true,
					},
					lsp_references = lsp_picker,
					lsp_definitions = lsp_picker,
					lsp_implementations = lsp_picker,
					lsp_type_definitions = lsp_picker,
				},
			})

			-- Load the extensions
			telescope.load_extension("fzf")

			vim.keymap.set("n", "<leader>pf", builtin.find_files, {})
			vim.keymap.set("n", "<C-p>", builtin.git_files, {})
			vim.keymap.set("n", "<leader>ps", builtin.live_grep, {})
			vim.keymap.set("n", "<leader>/", builtin.current_buffer_fuzzy_find, {})
		end,
	},
}
