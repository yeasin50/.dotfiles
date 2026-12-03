local devtools = require("config.flutter_devtools")

return {
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		opts = {
			open_mapping = [[<c-\>]],
			direction = "float",
			shade_terminals = true,
			shading_factor = 50,

			on_stdout = devtools.capture_devtools,
			on_stderr = devtools.capture_devtools,

			float_opts = {
				border = "rounded",
				width = function()
					return math.floor(vim.o.columns * 0.95)
				end,
				height = function()
					return math.floor(vim.o.lines * 0.9)
				end,
			},
		},
		keys = {
			{
				"<leader>dt",
				devtools.open_devtools,
				desc = "Open Flutter DevTools",
			},
		},
	},
}
