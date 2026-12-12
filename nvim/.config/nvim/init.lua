vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.colorcolumn = "120"

vim.opt.clipboard = "unnamedplus"
vim.opt.cmdheight = 0
vim.opt.linespace = 8

vim.opt.numberwidth = 4
vim.opt.signcolumn = "yes"
vim.o.number = true
vim.opt.relativenumber = true

vim.o.mouse = "a"
vim.opt.wrap = true

vim.opt.spell = true
vim.opt.spelllang = { "en_us" }

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "markdown", "text" },
	callback = function()
		vim.opt_local.spell = true
	end,
})

vim.keymap.set("n", "<leader>`", "<C-^>", {
	desc = "Switch to last buffer",
})
-- vim.keymap.set("n", "<Esc>", ":nohlsearch<CR>", { desc = "Clear search highlight" })

-- Save cursor position in views, NOT folds (stops files opening folded)
vim.opt.viewoptions = { "cursor", "folds" } -- remove "folds" if you never want folds saved:
vim.opt.viewoptions = { "cursor", "slash", "unix" }

-- Save view only for normal, named file buffers
vim.api.nvim_create_autocmd("BufWinLeave", {
	callback = function(args)
		if vim.bo[args.buf].buftype == "" and vim.api.nvim_buf_get_name(args.buf) ~= "" then
			vim.cmd("silent! mkview")
		end
	end,
})

-- Load view only for real files
vim.api.nvim_create_autocmd("BufWinEnter", {
	callback = function(args)
		local ft = vim.bo[args.buf].filetype
		if ft ~= "oil" and vim.api.nvim_buf_get_name(args.buf) ~= "" then
			vim.cmd("silent! loadview")
		end
	end,
})

-- Shift + LEFT/Right: select next word
vim.api.nvim_set_keymap("i", "<S-Left>", "<Esc>vbgi", { noremap = true, silent = true })
vim.api.nvim_set_keymap("i", "<S-Right>", "<Esc>vwea", { noremap = true, silent = true })

-- -- Auto-close parentheses
-- vim.api.nvim_set_keymap('i', '(', '()<Left>', { noremap = true, silent = true })
--
-- -- Auto-close square brackets
-- vim.api.nvim_set_keymap('i', '[', '[]<Left>', { noremap = true, silent = true })
--
-- -- Auto-close curly braces
-- vim.api.nvim_set_keymap('i', '{', '{}<Left>', { noremap = true, silent = true })
--

require("config.plugins.go_modify_tags")
require("config.lazy")
require("config.neovide")

--->> Transparent theme config
-- for wallust or capicino
-- vim.opt.termguicolors = true
-- -- Transparent background
vim.cmd([[
  highlight Normal guibg=NONE ctermbg=NONE
  highlight NormalNC guibg=NONE ctermbg=NONE
  highlight SignColumn guibg=NONE ctermbg=NONE
  highlight VertSplit guibg=NONE ctermbg=NONE
  highlight StatusLine guibg=NONE ctermbg=NONE
]])
--- << End of  Transparent theme

---
-- vim.keymap.set("n", "<leader>rr", function()
-- 	vim.cmd("source $MYVIMRC")
--
-- 	vim.defer_fn(function()
-- 		if type(copyWith) == "function" then
-- 			copyWith()
-- 		else
-- 			vim.notify("copyWith() is not defined after reload", vim.log.levels.ERROR)
-- 		end
-- 	end, 50)
-- end, { desc = "Reload init.lua and run copyWith()" })

-- Disable F1 key in normal, insert, and visual mode; it conflicts with  my recording hotkey
-- And Alt+Enter for toggle full screen in bspwm
for _, mode in ipairs({ "n", "i", "v" }) do
	vim.keymap.set(mode, "<F1>", "<Nop>", { silent = true })
	vim.keymap.set(mode, "<Alt+Enter>", "<Nop>", { silent = true })
end

-------
local function generate_barrel()
	-- Folder containing the current buffer
	local dir = vim.fn.expand("%:p:h")

	-- Folder name = barrel filename
	local folder_name = vim.fn.fnamemodify(dir, ":t")

	-- Barrel file: <folder>/<folder>.dart
	local barrel = dir .. "/" .. folder_name .. ".dart"

	-- Find all Dart files in the folder
	local files = vim.fn.glob(dir .. "/*.dart", false, true)

	local exports = {}

	for _, file in ipairs(files) do
		local filename = vim.fn.fnamemodify(file, ":t")

		-- Don't export the barrel itself
		if filename ~= folder_name .. ".dart" then
			table.insert(exports, string.format("export '%s';", filename))
		end
	end

	table.sort(exports)

	-- Create/overwrite barrel file
	vim.fn.writefile(exports, barrel)

	print("Generated: " .. barrel)
end

vim.api.nvim_create_user_command("Barrel", generate_barrel, {})

vim.keymap.set("n", "<leader>ww", function()
	vim.lsp.buf.code_action({
		apply = true,
		filter = function(action)
			return action.title:find("Wrap with widget") ~= nil
		end,
	})

	-- Wait 50ms for the LSP to apply the text, then move back one word
	vim.defer_fn(function()
		vim.cmd("normal! b")

		-- Optional: Replace `b` with `cw` above if you want it to
		-- instantly delete the word and drop you into Insert mode.
	end, 50)
end, { desc = "Wrap with widget and target name" })

vim.filetype.add({
	extension = {
		drift = "sql",
	},
})
