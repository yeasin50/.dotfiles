return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		cmd = "Neotree",
		keys = {
			{ "<leader>e", ":Neotree toggle<CR>", desc = "Toggle File Explorer" },
		},
		config = function()
			require("neo-tree").setup({
				sources = { "filesystem", "buffers", "git_status" },
				filesystem = {
					follow_current_file = {
						enabled = true,
					},
					use_libuv_file_watcher = true,
				},
				window = { width = 35 },
				diagnostics = {
					enable = true,
					show_on_dirs = true,
				},
			})

			-- Transparent Neo-tree background
			local function transparent_neo_tree()
				for _, group in ipairs({
					"NeoTreeNormal",
					"NeoTreeNormalNC",
					"NeoTreeEndOfBuffer",
					"NeoTreeWinSeparator",
					"NeoTreeCursorLine",
					"NeoTreeSignColumn",
				}) do
					vim.api.nvim_set_hl(0, group, {
						bg = "NONE",
						ctermbg = "NONE",
					})
				end
			end

			transparent_neo_tree()

			vim.api.nvim_create_autocmd("ColorScheme", {
				callback = transparent_neo_tree,
			})

			-- auto-refresh diagnostics in Neo-tree
			vim.api.nvim_create_autocmd({ "DiagnosticChanged" }, {
				callback = function()
					pcall(function()
						require("neo-tree.sources.diagnostics").refresh()
					end)
				end,
			})
		end,
	},

	{
		"antosha417/nvim-lsp-file-operations",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-neo-tree/neo-tree.nvim",
		},
		config = function()
			require("lsp-file-operations").setup()
		end,
	},

	{
		"s1n7ax/nvim-window-picker",
		version = "2.*",
		config = function()
			require("window-picker").setup({
				autoselect_one = true,
				filter_rules = {
					include_current_win = false,
					bo = {
						filetype = { "neo-tree", "neo-tree-popup", "notify" },
						buftype = { "terminal", "quickfix" },
					},
				},
			})
		end,
	},
}
