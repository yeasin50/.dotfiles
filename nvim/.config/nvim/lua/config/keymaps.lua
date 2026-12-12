vim.keymap.set("n", "-", "<cmd>Oil --float<CR>", { desc = "open parent directory in Oil" })

vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, { desc = "LSP Rename symbol" })

-- Visual line movement
vim.opt.wrap = true
vim.opt.linebreak = true
vim.keymap.set("n", "j", "gj", { desc = "Move down visual line" })
vim.keymap.set("n", "k", "gk", { desc = "Move up visual line" })
vim.keymap.set("n", "<Down>", "gj", { desc = "Move down visual line" })
vim.keymap.set("n", "<Up>", "gk", { desc = "Move up visual line" })

-- Move up by two half-pages and center
vim.keymap.set("n", "<C-u>", function()
	local lines = math.floor(vim.fn.winheight(0) * 0.35) -- 35% of window height
	vim.cmd("normal! " .. lines .. "kzz") -- move up and center
end, { desc = "Move up by 35% of a page and center" })

vim.keymap.set("n", "zz", function()
	local win_height = vim.fn.winheight(0)
	local target_offset = math.floor(win_height / 3) -- 25% from top
	local cursor_line = vim.fn.line(".")
	local new_topline = cursor_line - target_offset
	if new_topline < 1 then
		new_topline = 1
	end
	vim.fn.winrestview({ topline = new_topline })
end, { desc = "Scroll so current line is 25% from top" })
---

vim.keymap.set("n", "<C-q>", function()
	local bufnr = vim.api.nvim_get_current_buf()
	local alt = vim.fn.bufnr("#")

	vim.cmd("bdelete " .. bufnr)

	if alt ~= -1 and vim.api.nvim_buf_is_valid(alt) then
		vim.cmd("buffer " .. alt)
	else
		vim.cmd("enew")
	end
end, { desc = "Close current buffer" })

vim.keymap.set("v", "<leader>p", '"_dP', { desc = "Paste without removing from  register" })

vim.keymap.set("n", "<leader>f", function()
	require("conform").format({
		lsp_format = "fallback",
	})
end, { desc = "Format code with LSP" })

vim.keymap.set("n", "<leader>cd", function()
	vim.diagnostic.open_float(nil, { focus = false, border = "rounded" })
end, { desc = "Show Diagnostics (Cursor Float)" })

vim.api.nvim_create_user_command("BuildRunner", function()
	vim.cmd("botright vsplit | terminal dart pub run build_runner build --delete-conflicting-outputs")
end, {})

---  switch  to buffer
function _G.goto_buffer(n)
	local buffers = {}
	for _, buf in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
		table.insert(buffers, buf.bufnr)
	end
	if n <= #buffers then
		vim.api.nvim_set_current_buf(buffers[n])
	end
end

-- mappings
for i = 1, 9 do
	vim.api.nvim_set_keymap(
		"n",
		"<M-" .. i .. ">",
		string.format([[<cmd>lua _G.goto_buffer(%d)<CR>]], i),
		{ noremap = true, silent = true }
	)
end

local run = require("config.run_file")

-- Smart Run keymap
vim.keymap.set("n", "<leader>r", run.fileRunner, {
	desc = "Smart Run (Dart(Flutter HotRestart)/C(gcc)/Python(Manim))",
})

-- Fold like emacs  on  tab press
function _G.md_fold(lnum)
	local h = vim.fn.getline(lnum):match("^(#+)%s")
	return h and (">" .. #h) or "="
end

vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType" }, {
	callback = function(ev)
		if vim.api.nvim_buf_get_name(ev.buf):sub(-3):lower() ~= ".md" then
			return
		end
		vim.wo.foldmethod = "expr"
		vim.wo.foldexpr = "v:lua.md_fold(v:lnum)"
		vim.wo.foldlevel = 99
		vim.keymap.set("n", "<Tab>", function()
			return vim.api.nvim_get_current_line():match("^#+%s") and "za" or "<Tab>"
		end, { buffer = ev.buf, expr = true, silent = true })
	end,
})
